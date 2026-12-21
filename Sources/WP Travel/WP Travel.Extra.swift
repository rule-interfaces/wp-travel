public import Cardinal
public import Tagged

extension `WP Travel` {
    @frozen public enum Extra {}
}

extension `WP Travel`.Extra {
    public typealias ID = Tagged<`WP Travel`.Extra, Cardinal>
}
