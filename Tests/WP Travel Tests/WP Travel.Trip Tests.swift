import Cardinal
import JSON
import Testing
import WP_Travel

extension `WP Travel`.Localized.Test.Unit {
    static let described = """
        {"currency":"EUR","trip_data":{"trip_code":"LK12","enable_sale":true,"group_size":8,\
        "trip_duration":{"days":"6","nights":"5","booking_start":"2030-01-01T00:00:00.000Z"},\
        "trip_overview":"<p>Six days by the lakes.</p>","trip_include":"<p>Hotels</p>","trip_exclude":"<p>Flights</p>","trip_outline":"",\
        "faqs":[{"question":"How fit?","answer":"Fit enough.","global":"no","global_faq_id":""}],\
        "trip_tabs":[{"id":0,"label":"Overview","tab_key":"overview","show_in_menu":true},\
        {"id":1,"label":"Travel","tab_key":"Travel","show_in_menu":false}],\
        "utilities":{"wp_travel_trip_code":"LK12","wp_travel_itinerary_custom_tab_cnt_":\
        [{"label":"Travel","tab_key":"Travel","content":"By train.","show_in_menu":"yes","custom":"yes"}]},\
        "map_data":{"lat":"","lng":"","loc":"","zoomlevel":10,"use_lat_lng":"no"},\
        "pricings":[{"id":4,"title":"Double","min_pax":1,"max_pax":10,"trip_extras":["30","31"],\
        "categories":[{"id":10,"price_per":"person","regular_price":"1200","is_sale":true,"sale_price":"1100"}]},\
        {"id":5,"title":"Single","min_pax":1,"max_pax":4,"trip_extras":[],\
        "categories":[{"id":10,"price_per":"person","regular_price":"1500","is_sale":false,"sale_price":""}]}]}}
        """

    @Test
    func `a described trip reads back as itself, its duration and extras included`() throws {
        let localized = try `WP Travel`.Localized(jsonString: Self.described)

        #expect(try `WP Travel`.Localized(json: localized.json) == localized)
    }

    @Test
    func `a duration without nights reads back without nights`() throws {
        let duration = `WP Travel`.Duration(days: 6, nights: nil)

        #expect(try `WP Travel`.Duration(json: duration.json) == duration)
    }

    @Test
    func `a trip gives its code, duration, sale, group, texts, questions, tabs and place`() throws {
        let trip = try `WP Travel`.Localized(jsonString: Self.described).trip

        #expect(trip.code == "LK12")
        #expect(trip.sale == true)
        #expect(trip.group == 8)
        #expect(trip.duration == `WP Travel`.Duration(days: 6, nights: 5))
        #expect(trip.overview == "<p>Six days by the lakes.</p>")
        #expect(trip.includes == "<p>Hotels</p>")
        #expect(trip.excludes == "<p>Flights</p>")
        #expect(trip.outline?.isEmpty == true)
        #expect(trip.questions == [`WP Travel`.Question(question: "How fit?", answer: "Fit enough.")])
        #expect(trip.tabs?.map(\.key) == ["overview", "Travel"])
        #expect(trip.tabs?.map(\.shown) == [true, false])
        #expect(trip.utilities?.tabs == [`WP Travel`.Tab.Custom(key: "Travel", label: "Travel", content: "By train.", shown: .yes)])
        #expect(trip.map?.location?.isEmpty == true)
        #expect(trip.map?.zoom == 10)
    }

    @Test
    func `a pricing gives how many may book it and the extras it offers`() throws {
        let pricings = try `WP Travel`.Localized(jsonString: Self.described).trip.pricings

        #expect(pricings.map(\.minimum) == [1, 1])
        #expect(pricings.map(\.maximum) == [10, 4])
        #expect(pricings.first?.extras == [30, 31].map { `WP Travel`.Extra.ID(Cardinal(Swift.UInt($0))) })
        #expect(pricings.last?.extras == [])
    }

    @Test
    func `an empty count of nights is no count`() throws {
        let duration = try `WP Travel`.Duration(jsonString: #"{"days":"1","nights":""}"#)

        #expect(duration == `WP Travel`.Duration(days: 1, nights: nil))
    }
}
