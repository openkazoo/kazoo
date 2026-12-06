-module(kz_http_util_tests).

-include_lib("eunit/include/eunit.hrl").

urldecode_test_() ->
    [urldecode_legacy()
    ,urldecode_rfc()
    ,urldecode()
    ].

urldecode_legacy() ->
    [?_assertEqual(<<"abcd">>, kz_http_util:urldecode(<<"abcd">>, 'legacy'))
    ,?_assertEqual(<<"a b c d">>, kz_http_util:urldecode(<<"a+b+c+d">>, 'legacy'))
    ,?_assertEqual(<<"a b c d">>, kz_http_util:urldecode(<<"a%20b%20c%20d">>, 'legacy'))
    ,?_assertEqual(<<"a b c d">>, kz_http_util:urldecode(<<"a%20b+c%20d">>, 'legacy'))
    ,?_assertEqual(<<"a!b*c'd">>, kz_http_util:urldecode(<<"a%21b%2Ac%27d">>, 'legacy'))
    ,?_assertEqual(<<"!*'abcd">>, kz_http_util:urldecode(<<"%21%2A%27abcd">>, 'legacy'))
    ,?_assertEqual(<<"abcd!*'">>, kz_http_util:urldecode(<<"abcd%21%2A%27">>, 'legacy'))
    ,?_assertEqual(<<"()a;b:c@d&=">>, kz_http_util:urldecode(<<"%28%29a%3Bb%3Ac%40d%26%3D">>, 'legacy'))
    ,?_assertEqual(<<"+$,/?#[]">>, kz_http_util:urldecode(<<"%2B%24%2C%2F%3F%23%5B%5D">>, 'legacy'))
    ,?_assertEqual(<<"oetnh98(*&!@)#$*)!&*$TOHEDU)(FKQJTHDOE*UF**)(!@#&)~~()~*TOEADHuaoeua+?+OE{?LER?\"SN_<T>:QNJZVWM">>, kz_http_util:urldecode(<<"oetnh98(*%26!%40)%23%24*)!%26*%24TOHEDU)(FKQJTHDOE*UF**)(!%40%23%26)~~()~*TOEADHuaoeua%2B%3F%2BOE%7B%3FLER%3F%22SN_%3CT%3E%3AQNJZVWM">>, 'legacy'))
    ,?_assertEqual(<<"abcd">>, kz_http_util:urldecode(<<"%61%62%63%64">>, 'legacy'))
    ].

urldecode_rfc() ->
    [?_assertEqual(<<"abcd">>, kz_http_util:urldecode(<<"abcd">>, 'rfc'))
    ,?_assertEqual(<<"a+b+c+d">>, kz_http_util:urldecode(<<"a+b+c+d">>, 'rfc'))
    ,?_assertEqual(<<"a b c d">>, kz_http_util:urldecode(<<"a%20b%20c%20d">>, 'rfc'))
    ,?_assertEqual(<<"a b+c d">>, kz_http_util:urldecode(<<"a%20b+c%20d">>, 'rfc'))
    ,?_assertEqual(<<"a!b*c'd">>, kz_http_util:urldecode(<<"a%21b%2Ac%27d">>, 'rfc'))
    ,?_assertEqual(<<"!*'abcd">>, kz_http_util:urldecode(<<"%21%2A%27abcd">>, 'rfc'))
    ,?_assertEqual(<<"abcd!*'">>, kz_http_util:urldecode(<<"abcd%21%2A%27">>, 'rfc'))
    ,?_assertEqual(<<"()a;b:c@d&=">>, kz_http_util:urldecode(<<"%28%29a%3Bb%3Ac%40d%26%3D">>, 'rfc'))
    ,?_assertEqual(<<"+$,/?#[]">>, kz_http_util:urldecode(<<"%2B%24%2C%2F%3F%23%5B%5D">>, 'rfc'))
    ,?_assertEqual(<<"oetnh98(*&!@)#$*)!&*$TOHEDU)(FKQJTHDOE*UF**)(!@#&)~~()~*TOEADHuaoeua+?+OE{?LER?\"SN_<T>:QNJZVWM">>, kz_http_util:urldecode(<<"oetnh98(*%26!%40)%23%24*)!%26*%24TOHEDU)(FKQJTHDOE*UF**)(!%40%23%26)~~()~*TOEADHuaoeua%2B%3F%2BOE%7B%3FLER%3F%22SN_%3CT%3E%3AQNJZVWM">>, 'rfc'))
    ,?_assertEqual(<<"abcd">>, kz_http_util:urldecode(<<"%61%62%63%64">>, 'rfc'))
    ].

urldecode() ->
    [?_assertEqual(<<"abcd">>, kz_http_util:urldecode(<<"abcd">>))
    ,?_assertEqual(<<"a b c d">>, kz_http_util:urldecode(<<"a+b+c+d">>))
    ,?_assertEqual(<<"a b c d">>, kz_http_util:urldecode(<<"a%20b%20c%20d">>))
    ,?_assertEqual(<<"a b c d">>, kz_http_util:urldecode(<<"a%20b+c%20d">>))
    ,?_assertEqual(<<"a!b*c'd">>, kz_http_util:urldecode(<<"a%21b%2Ac%27d">>))
    ,?_assertEqual(<<"!*'abcd">>, kz_http_util:urldecode(<<"%21%2A%27abcd">>))
    ,?_assertEqual(<<"abcd!*'">>, kz_http_util:urldecode(<<"abcd%21%2A%27">>))
    ,?_assertEqual(<<"()a;b:c@d&=">>, kz_http_util:urldecode(<<"%28%29a%3Bb%3Ac%40d%26%3D">>))
    ,?_assertEqual(<<"+$,/?#[]">>, kz_http_util:urldecode(<<"%2B%24%2C%2F%3F%23%5B%5D">>))
    ,?_assertEqual(<<"oetnh98(*&!@)#$*)!&*$TOHEDU)(FKQJTHDOE*UF**)(!@#&)~~()~*TOEADHuaoeua+?+OE{?LER?\"SN_<T>:QNJZVWM">>, kz_http_util:urldecode(<<"oetnh98(*%26!%40)%23%24*)!%26*%24TOHEDU)(FKQJTHDOE*UF**)(!%40%23%26)~~()~*TOEADHuaoeua%2B%3F%2BOE%7B%3FLER%3F%22SN_%3CT%3E%3AQNJZVWM">>))
    ,?_assertEqual(<<"abcd">>, kz_http_util:urldecode(<<"%61%62%63%64">>))
    ].

query_string_test_() ->
    Tests = [{[{<<"foo">>, <<"bar">>}, {<<"baz">>, <<"wibble \r\n">>}, {<<"z">>, <<"1">>}]
             ,<<"foo=bar&baz=wibble+%0D%0A&z=1">>
             }
            ,{[{<<"">>, <<"bar">>}, {<<"baz">>, <<"wibble \r\n">>}, {<<"z">>, <<"">>}]
             ,<<"=bar&baz=wibble+%0D%0A&z=">>
             }
            ,{[{<<"foo">>, <<"bar">>}, {<<"baz">>, <<"wibble \r\n">>}, {<<"z">>, <<"1">>}]
             ,<<"foo=bar&baz=wibble+%0D%0A&z=1">>
             }
            ,{[], <<>>}
            ,{[{<<"via">>, <<"example.org">>}, {<<"via">>, <<"other.example.org">>}]
             ,<<"via=example.org&via=other.example.org">>
             }
            ],
    [?_assertEqual([{<<"foo">>, <<"">>}, {<<"bar">>, <<"">>}, {<<"baz">>, <<"">>}], kz_http_util:parse_query_string(<<"foo;bar&baz">>))
     | [encode_decode(Decoded, Encoded)
        || {Decoded, Encoded} <- Tests
       ]
    ].

encode_decode(Decoded, Encoded) ->
    [?_assertEqual(Decoded, kz_http_util:parse_query_string(Encoded))
    ,?_assertEqual(Encoded, iolist_to_binary(kz_http_util:props_to_querystring(Decoded)))
    ].

urlsplit_test_() ->
    [?_assertEqual({<<"">>, <<"">>, <<"/foo">>, <<"">>, <<"bar?baz">>}, kz_http_util:urlsplit(<<"/foo#bar?baz">>))
    ,?_assertEqual({<<"http">>, {<<"host">>, 345}, <<"/foo">>, <<"">>, <<"bar?baz">>}, kz_http_util:urlsplit(<<"http://host:345/foo#bar?baz">>))
    ,?_assertEqual({<<"http">>, <<"host">>, <<"">>, <<"">>, <<"">>}, kz_http_util:urlsplit(<<"http://host">>))
    ,?_assertEqual({<<"">>, <<"">>, <<"/wiki/Category:Fruit">>, <<"">>, <<"">>}, kz_http_util:urlsplit(<<"/wiki/Category:Fruit">>))
    ,?_assertEqual({<<"https">>, {{<<"client.host">>, 1234}, <<"username">>, <<"password">>}, <<>>, <<>>, <<>>}
                  ,kz_http_util:urlsplit(<<"https://username:password@client.host:1234">>)
                  )
    ].

urlunsplit_test_() ->
    [?_assertEqual(<<"/foo#bar?baz">>, kz_http_util:urlunsplit({<<"">>, <<"">>, <<"/foo">>, <<"">>, <<"bar?baz">>}))
    ,?_assertEqual(<<"http://host:port/foo#bar?baz">>, kz_http_util:urlunsplit({<<"http">>, <<"host:port">>, <<"/foo">>, <<"">>, <<"bar?baz">>}))
    ].

url_split_unsplit_test_() ->
    Tests = [{<<"">>, <<"">>, <<"/foo">>, <<"">>, <<"bar?baz">>}
            ,{<<"http">>, {<<"host">>, 345}, <<"/foo">>, <<"">>, <<"bar?baz">>}
            ,{<<"http">>, <<"host">>, <<"">>, <<"">>, <<"">>}
            ,{<<"">>, <<"">>, <<"/wiki/Category:Fruit">>, <<"">>, <<"">>}
            ,{<<"https">>, {{<<"client.host">>, 1234}, <<"username">>, <<"password">>}, <<>>, <<>>, <<>>}
            ],
    [?_assertEqual(Test, kz_http_util:urlsplit(kz_http_util:urlunsplit(Test)))
     || Test <- Tests
    ].

urlencode_test_() ->
    QS = kz_http_util:json_to_querystring(
           kz_json:from_list([{<<"bar">>, <<"baz">>}])
          ),

    [?_assertEqual(<<"1">>, kz_http_util:urlencode(1))
     %% ,?_assertEqual(<<"1.1">>, kz_http_util:urlencode(1.1))
    ,?_assertEqual(<<"1">>, kz_http_util:urlencode(<<"1">>))
    ,?_assertEqual(<<"1.1">>, kz_http_util:urlencode(<<"1.1">>))
    ,?_assertEqual(<<"foo">>, kz_http_util:urlencode(<<"foo">>))
    ,?_assertEqual(<<"foo">>, kz_http_util:urlencode("foo", 'legacy'))
    ,?_assertEqual(<<"foo">>, kz_http_util:urlencode('foo', 'legacy'))
    ,?_assertEqual(<<"foo+bar">>, kz_http_util:urlencode(<<"foo bar">>, 'legacy'))
    ,?_assertEqual(<<"foo%0A">>, kz_http_util:urlencode(<<"foo\n">>, 'legacy'))
    ,?_assertEqual(<<"foo%3B%26%3D">>, kz_http_util:urlencode(<<"foo;&=">>))
    ,?_assertEqual(<<"http://host:port/foo?bar=baz">>
                  ,kz_http_util:urlunsplit({<<"http">>, <<"host:port">>, <<"/foo">>, QS, <<>>})
                  )
    ].


json_to_querystring_test_() ->
    Tests = [{<<"{}">>, <<>>}
            ,{<<"{\"foo\":\"bar\"}">>, <<"foo=bar">>}
            ,{<<"{\"foo\":\"bar\",\"fizz\":\"buzz\"}">>, <<"foo=bar&fizz=buzz">>}
            ,{<<"{\"foo\":\"bar\",\"fizz\":\"buzz\",\"arr\":[1,3,5]}">>, <<"foo=bar&fizz=buzz&arr[]=1&arr[]=3&arr[]=5">>}
            ,{<<"{\"Msg-ID\":\"123-abc\"}">>, <<"Msg-ID=123-abc">>}
            ,{<<"{\"url\":\"http://user:pass@host:port/\"}">>, <<"url=http%3A%2F%2Fuser%3Apass%40host%3Aport%2F">>}
            ,{<<"{\"topkey\":{\"subkey1\":\"v1\",\"subkey2\":\"v2\",\"subkey3\":[\"v31\",\"v32\"]}}">>
             ,<<"topkey[subkey1]=v1&topkey[subkey2]=v2&topkey[subkey3][]=v31&topkey[subkey3][]=v32">>}
            ,{<<"{\"topkey\":{\"subkey1\":\"v1\",\"subkey2\":{\"k3\":\"v3\"}}}">>
             ,<<"topkey[subkey1]=v1&topkey[subkey2][k3]=v3">>}
            ],
    [?_assertEqual(QS, kz_term:to_binary(
                         kz_http_util:json_to_querystring(
                           kz_json:decode(JSON)
                          )
                        )
                  )
     || {JSON, QS} <- Tests
    ].

props_to_querystring_test_() ->
    Tests = [
             {[], <<>>},
             {[{<<"foo">>, <<"bar">>}], <<"foo=bar">>},
             {[{<<"foo">>, <<"bar">>}, {<<"fizz">>, <<"buzz">>}], <<"foo=bar&fizz=buzz">>},
             {
              [
               {'foo', <<"bar">>},
               {<<"fizz">>, <<"buzz">>},
               {<<"arr">>, [1, 3, 5]}
              ],
              <<"foo=bar&fizz=buzz&arr[]=1&arr[]=3&arr[]=5">>
             },
             {[{<<"Msg-ID">>, <<"123-abc">>}], <<"Msg-ID=123-abc">>},
             {
              [{<<"url">>, <<"http://user:pass@host:port/">>}],
              <<"url=http%3A%2F%2Fuser%3Apass%40host%3Aport%2F">>
             }
            ],
    [
     ?_assertEqual(QS, kz_term:to_binary(kz_http_util:props_to_querystring(Props)))
     || {Props, QS} <- Tests
    ].

uri_test_() ->
    [?_assertEqual(<<"http://test.com/path1/path2">>, kz_http_util:uri(<<"http://test.com">>, [<<"path1">>, <<"path2">>]))
    ,?_assertEqual(<<"http://192.168.0.1:8888/path1/path2">>, kz_http_util:uri(<<"http://192.168.0.1:8888/">>, [<<"path1">>, <<"path2">>]))
    ,?_assertEqual(<<"http://test.com/path1/path2">>, kz_http_util:uri(<<"http://test.com/">>, [<<"path1/">>, <<"path2/">>]))
    ].

resolve_uri_test_() ->
    RawPath = <<"http://pivot/script.php">>,
    Relative = <<"script2.php">>,
    [?_assertEqual(<<"http://pivot/script2.php">>, kz_http_util:resolve_uri(RawPath, Relative))
    ,?_assertEqual(<<"http://pivot/script2.php">>, kz_http_util:resolve_uri(RawPath, <<"/", Relative/binary>>))
    ,?_assertEqual(Relative, kz_http_util:resolve_uri(Relative, undefined))
    ,?_assertEqual(RawPath, kz_http_util:resolve_uri(Relative, RawPath))
    ,?_assertEqual(Relative, kz_http_util:resolve_uri(kz_term:to_list(Relative), undefined))
    ,?_assertEqual(RawPath, kz_http_util:resolve_uri(kz_term:to_list(Relative), RawPath))
    ,?_assertEqual(RawPath, kz_http_util:resolve_uri(Relative, kz_term:to_list(RawPath)))
    ,?_assertEqual(<<"http://host/d1/d2/a">>, kz_http_util:resolve_uri(<<"http://host/d1/d2/d3/file.ext">>, <<"../.././a">>))
    ].

resolve_uri_path_test_() ->
    RawPath = <<"http://pivot/script.php">>,
    Relative = <<"script2.php">>,
    RawPathList = [<<"http:">>, <<>>, <<"pivot">>, <<"script2.php">>],
    [?_assertEqual(RawPathList, kz_http_util:resolve_uri_path(RawPath, Relative))
    ,?_assertEqual(RawPathList, kz_http_util:resolve_uri_path(RawPath, <<"/", Relative/binary>>))
    ].

%% Regression: uri_string:parse omits the port (and returns an empty path) when
%% the URL doesn't spell them out, which used to crash uri_parse with a badmatch.
uri_parse_test_() ->
    [?_assertEqual({'ok', "https", "auth.example.com", 443, "/"}
                  ,kz_http_util:uri_parse("https://auth.example.com")
                  )
    ,?_assertEqual({'ok', "http", "example.com", 80, "/"}
                  ,kz_http_util:uri_parse("http://example.com")
                  )
    ,?_assertEqual({'ok', "https", "auth.example.com", 443, "/oauth2/v1/userinfo"}
                  ,kz_http_util:uri_parse("https://auth.example.com/oauth2/v1/userinfo")
                  )
    ,?_assertEqual({'ok', "https", "idp.example.com", 8443, "/"}
                  ,kz_http_util:uri_parse("https://idp.example.com:8443")
                  )
    ,?_assertEqual({'ok', "http", "idp.example.com", 8080, "/realms/x/userinfo"}
                  ,kz_http_util:uri_parse("http://idp.example.com:8080/realms/x/userinfo")
                  )
    ,?_assertEqual({'ok', <<"https">>, <<"auth.example.com">>, 443, <<"/">>}
                  ,kz_http_util:uri_parse(<<"https://auth.example.com">>)
                  )
    ,?_assertEqual({'ok', <<"https">>, <<"auth.example.com">>, 443, <<"/oauth2">>}
                  ,kz_http_util:uri_parse(<<"https://auth.example.com/oauth2">>)
                  )
    ,?_assertEqual({'ok', "HTTPS", "auth.example.com", 443, "/"}
                  ,kz_http_util:uri_parse("HTTPS://auth.example.com")
                  )
    ,?_assertEqual({'ok', "https", "auth.example.com", 443, "/"}
                  ,kz_http_util:uri_parse("https://auth.example.com:")
                  )
    ,?_assertEqual({'ok', "ws", "example.com", 'undefined', "/"}
                  ,kz_http_util:uri_parse("ws://example.com")
                  )
    ,?_assertEqual({'ok', "ftps", "ftp.example.com", 21, "/"}
                  ,kz_http_util:uri_parse("ftps://ftp.example.com")
                  )
    ].

parse_ftp_url_test_() ->
    [?_assertEqual({'ok', {'ftp', "", "ftp.example.com", 21, "/", ""}}
                  ,kz_http_util:parse_ftp_url("ftp://ftp.example.com")
                  )
    ,?_assertEqual({'ok', {'ftps', "user:pass", "ftp.example.com", 21, "/recordings", ""}}
                  ,kz_http_util:parse_ftp_url("ftps://user:pass@ftp.example.com/recordings")
                  )
    ,?_assertEqual({'ok', {'ftp', "user:pass", "10.0.0.1", 2121, "/a/b.mp3", "?x=1"}}
                  ,kz_http_util:parse_ftp_url("FTP://user:pass@10.0.0.1:2121/a/b.mp3?x=1")
                  )
    ,?_assertEqual({'ok', {'ftp', "", "ftp.example.com", 21, "/a", ""}}
                  ,kz_http_util:parse_ftp_url("ftp://ftp.example.com:/a")
                  )
    ,?_assertMatch({'error', _}, kz_http_util:parse_ftp_url("https://example.com/a"))
    ,?_assertMatch({'error', _}, kz_http_util:parse_ftp_url("ftp:///no-host"))
    ,?_assertMatch({'error', _}, kz_http_util:parse_ftp_url("ftp://exa mple.com/a"))
    ,?_assertEqual({'ok', {'ftp', "", "::1", 21, "/a", ""}}
                  ,kz_http_util:parse_ftp_url("ftp://[::1]/a")
                  )
    ].

ftp_user_pass_test_() ->
    [?_assertEqual({'ok', "user", "pass"}, kz_http_util:ftp_user_pass("user:pass"))
    ,?_assertEqual({'ok', "user", "p@ss:w/rd"}, kz_http_util:ftp_user_pass("user:p%40ss%3Aw%2Frd"))
    ,?_assertEqual({'ok', "user", "pa:ss"}, kz_http_util:ftp_user_pass("user:pa:ss"))
    ,?_assertEqual('error', kz_http_util:ftp_user_pass(""))
    ,?_assertEqual('error', kz_http_util:ftp_user_pass("user"))
    ,?_assertEqual('error', kz_http_util:ftp_user_pass("user:"))
    ,?_assertEqual('error', kz_http_util:ftp_user_pass(":pass"))
    ,?_assertEqual('error', kz_http_util:ftp_user_pass("user:p%zzss"))
    ].
