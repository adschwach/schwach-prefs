#!/bin/bash

# Find which classes are logging DEBUG messages most frequently
# ggrep either needs to be passed stdin from another command such as kubectl logs or a file must be specified (this command assumes the file debuglogs exists)
# The first ggrep extracts the classpath doing the logging. The regex is not ideal, and has to specify literally all of the options for method path to match
# Any log events that do not match these cases will be 
ggrep -Po "(?<=POST\\][[:space:]]).*(?=[[:space:]]-[[:space:]])|(?<=GET\\][[:space:]]).*(?=[[:space:]]-[[:space:]])|(?<=PATCH\\][[:space:]]).*(?=[[:space:]]-[[:space:]])|(?<=PUT\\][[:space:]]).*(?=[[:space:]]-[[:space:]])|(?<=DELETE\\][[:space:]]).*(?=[[:space:]]-[[:space:]])|(?<=\\[methodPath=\\][[:space:]]).*(?=[[:space:]]-[[:space:]])" ./debuglogs | grep -v 'DvrMetadataManagerImpl: getRecordingsItemByStb ends, recordings:\|c.c.a.d.\|n.c.d.\|dvr' | sort | uniq -c | sort

ignored_logs=('i.n.buffer.PooledByteBufAllocator' 'o.a.h.c.s.SSLConnectionSocketFactory' 'o.a.h.i.c.DefaultManagedHttpClientConnection' 'o.a.h.i.c.DefaultHttpClientConnectionOperator' 'c.d.d.c.ReplicationStrategy$NetworkTopologyStrategy' 'c.d.driver.core.ControlConnection' 'c.d.driver.core.SystemProperties' 'o.e.jetty.util.component.Container' 'com.amazonaws.internal.SdkSSLSocket' 'c.d.driver.core.HostConnectionPool' 'com.datastax.driver.core.Session' 'c.c.m.j.r.c.r.RequestContextAwareRequestInterceptor' 'o.a.h.impl.execchain.MainClientExec' 'o.e.jetty.servlet.ServletHandler' 'o.s.d.r.core.RedisConnectionUtils' 'o.e.j.u.component.AbstractLifeCycle' 'o.a.h.i.c.DefaultClientConnectionOperator' 'o.a.h.i.c.PoolingHttpClientConnectionManager' 'o.a.h.c.p.RequestProxyAuthentication' 'o.a.h.c.p.RequestTargetAuthentication' 'c.a.h.conn.ssl.SdkTLSSocketFactory' 'o.a.h.c.protocol.RequestAddCookies' 'o.a.h.c.protocol.RequestAuthCache' 'o.a.h.impl.client.DefaultHttpClient' 'c.c.m.j.r.c.h.RequestContextAwareCallable' 'o.a.h.i.c.DefaultClientConnection' 'c.c.m.j.r.context.RequestContexts' 'com.datastax.driver.core.Cluster' 'c.datastax.driver.core.Host.STATES') 

# Working for all but empty methodPath=, but works in regex tester
# (?<=POST\][[:space:]]).*(?=[[:space:]]-[[:space:]])|(?<=GET\][[:space:]]).*(?=[[:space:]]-[[:space:]])|(?<=PATCH\][[:space:]]).*(?=[[:space:]]-[[:space:]])|(?<=PUT\][[:space:]]).*(?=[[:space:]]-[[:space:]])|(?<=DELETE\][[:space:]]).*(?=[[:space:]]-[[:space:]])|(?<=\[methodPath=\][[:space:]]).*(?=[[:space:]]-[[:space:]])

unset ignored_log_regex
for i in "${!ignored_logs[@]}" ; do
  ignored_log_regex+="${ignored_logs[${i}]}"
  if [[ "$(expr ${#ignored_logs[@]} - 1)" != "${i}" ]]; then
    ignored_log_regex+='\|'
  fi
done

echo $ignored_log_regex


# First one matching anything after method path, next one needs to select all ahead of ' - ' and after '] '
# \[methodPath=.*\].\K(?<=\ ).*(?=[[:space:]]-[[:space:]])

# Matching from beginning, not working
# (?<=\[).*(?=[[:space:]]-[[:space:]])

# First expression matching under all circumstances (as best I can tell)
# \[.*\]\ \K.*(?=.*?\ -\ )                                (regex101.com)
# 
