// The 'test_zkvote' test program.
import zkvote.aleo;
program test_zkvote.aleo {
    @test
    script test_it() {
        let result: u32 = zkvote.aleo/main(1u32, 2u32);
        assert_eq(result, 3u32);
    }

    @test
    @should_fail
    transition do_nothing() {
        let result: u32 = zkvote.aleo/main(2u32, 3u32);
        assert_eq(result, 3u32);
    }

    @noupgrade
    async constructor() {}
}
