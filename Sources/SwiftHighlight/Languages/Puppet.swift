// Auto-generated from highlight.js
// Language: puppet

import Foundation

/// puppet language definition
public func puppetLanguage(_ hljs: HighlightJS) -> Language {
    let lang = Language()
    let mode1 = Mode()
    let mode2 = Mode()
    let mode3 = Mode()

    lang.name = "Puppet"
    lang.aliases = ["pp"]
    lang.contains = [
        .mode(mode1),
        .mode(mode2),
        .mode(mode3),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "class"
            mode.end = .regex("\\{|;")
            mode.illegal = .regex("=")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("title")
                    mode.begin = .regex("([A-Za-z_]|::)(\\w|::)*")
                    mode.relevance = 0
                    return mode
                }()),
                .mode(mode1),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.beginKeywords = "define"
            mode.end = .regex("\\{")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("section")
                    mode.begin = .regex("[a-zA-Z]\\w*")
                    mode.endsParent = true
                    return mode
                }()),
            ]
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[a-zA-Z]\\w*\\s+\\{")
            mode.returnBegin = true
            mode.end = .regex("\\S")
            mode.contains = [
                .mode({
                    let mode = Mode()
                    mode.scope = .single("keyword")
                    mode.begin = .regex("[a-zA-Z]\\w*")
                    mode.relevance = 0.2
                    return mode
                }()),
                .mode({
                    let mode = Mode()
                    mode.begin = .regex("\\{")
                    mode.end = .regex("\\}")
                    mode.keywords = .grouped(["$pattern": "[A-Za-z0-9_]+" as Any, "keyword": "and case default else elsif false if in import enherits node or true undef unless main settings $string" as Any, "literal": "alias audit before loglevel noop require subscribe tag owner ensure group mode name|0 changes context force incl lens load_path onlyif provider returns root show_diff type_check en_address ip_address realname command environment hour monute month monthday special target weekday creates cwd ogoutput refresh refreshonly tries try_sleep umask backup checksum content ctime ignore links mtime purge recurse recurselimit replace selinux_ignore_defaults selrange selrole seltype seluser source souirce_permissions sourceselect validate_cmd validate_replacement allowdupe attribute_membership auth_membership forcelocal ia_load_module members system host_aliases ip allowed_trunk_vlans description device_url duplex encapsulation etherchannel native_vlan speed principals allow_root auth_class auth_type authenticate_user k_of_n mechanisms rule session_owner shared options device fstype enable hasrestart directory present absent link atboot blockdevice dump pass remounts poller_tag use message withpath adminfile allow_virtual allowcdrom category configfiles flavor install_options instance package_settings platform responsefile status uninstall_options vendor unless_system_user unless_uid binary control flags hasstatus manifest pattern restart running start stop auths expiry groups home iterations key_membership keys managehome membership password password_max_age password_min_age profile_membership profiles project purge_ssh_keys role_membership roles salt shell uid baseurl cost descr enabled enablegroups exclude failovermethod gpgcheck gpgkey http_caching include includepkgs keepalive metadata_expire metalink mirrorlist priority protect proxy proxy_password proxy_username repo_gpgcheck s3_enabled skip_if_unavailable sslcacert sslclientcert sslclientkey sslverify mounted" as Any, "built_in": "architecture augeasversion blockdevices boardmanufacturer boardproductname boardserialnumber cfkey dhcp_servers domain ec2_ ec2_userdata facterversion filesystems ldom fqdn gid hardwareisa hardwaremodel hostname id|0 interfaces ipaddress ipaddress_ ipaddress6 ipaddress6_ iphostnumber is_virtual kernel kernelmajversion kernelrelease kernelversion lsbdistcodename lsbdistdescription lsbdistid lsbdistrelease lsbmajdistrelease lsbminordistrelease lsbrelease macaddress macaddress_ macosx_buildversion macosx_productname macosx_productversion macosx_productverson_major macosx_productversion_minor manufacturer memoryfree memorysize netmask metmask_ network_ operatingsystem operatingsystemmajrelease operatingsystemrelease osfamily partitions path physicalprocessorcount processor processorcount productname ps puppetversion rubysitedir rubyversion selinux selinux_config_mode selinux_config_policy selinux_current_mode selinux_enforced selinux_policyversion serialnumber sp_ sshdsakey sshecdsakey sshrsakey swapencrypted swapfree swapsize timezone type uniqueid uptime uptime_days uptime_hours uptime_seconds uuid virtual vlans xendomains zfs_version zonenae zones zpool_version" as Any])
                    mode.relevance = 0
                    mode.contains = [
                        .mode(mode3),
                        .mode(mode1),
                        .mode({
                            let mode = Mode()
                            mode.begin = .regex("[a-zA-Z_]+\\s*=>")
                            mode.returnBegin = true
                            mode.end = .regex("=>")
                            mode.contains = [
                                .mode({
                                    let mode = Mode()
                                    mode.scope = .single("attr")
                                    mode.begin = .regex("[a-zA-Z]\\w*")
                                    return mode
                                }()),
                            ]
                            return mode
                        }()),
                        .mode({
                            let mode = Mode()
                            mode.scope = .single("number")
                            mode.begin = .regex("(\\b0[0-7_]+)|(\\b0x[0-9a-fA-F_]+)|(\\b[1-9][0-9_]*(\\.[0-9_]+)?)|[0_]\\b")
                            mode.relevance = 0
                            return mode
                        }()),
                        .mode(mode2),
                    ]
                    return mode
                }()),
            ]
            mode.relevance = 0
            return mode
        }()),
    ]

    mode1.scope = .single("comment")
    mode1.begin = .regex("#")
    mode1.end = .regex("$")
    mode1.contains = [
        .mode({
            let mode = Mode()
            mode.scope = .single("doctag")
            mode.begin = .regex("[ ]*(?=(TODO|FIXME|NOTE|BUG|OPTIMIZE|HACK|XXX):)")
            mode.end = .regex("(TODO|FIXME|NOTE|BUG|OPTIMIZE|HACK|XXX):")
            mode.excludeBegin = true
            mode.relevance = 0
            return mode
        }()),
        .mode({
            let mode = Mode()
            mode.begin = .regex("[ ]+((?:I|a|is|so|us|to|at|if|in|it|on|[A-Za-z]+['](d|ve|re|ll|t|s|n)|[A-Za-z]+[-][a-z]+|[A-Za-z][a-z]{2,})[.]?[\\:]?([.][ ]|[ ])){3}")
            return mode
        }()),
    ]

    mode2.scope = .single("variable")
    mode2.begin = .regex("\\$([A-Za-z_]|::)(\\w|::)*")

    mode3.scope = .single("string")
    mode3.contains = [
        .mode({
            let mode = Mode()
            mode.begin = .regex("\\\\[\\s\\S]")
            mode.relevance = 0
            return mode
        }()),
        .mode(mode2),
    ]
    mode3.variants = [
        {
            let mode = Mode()
            mode.begin = .regex("'")
            mode.end = .regex("'")
            return mode
        }(),
        {
            let mode = Mode()
            mode.begin = .regex("\"")
            mode.end = .regex("\"")
            return mode
        }(),
    ]

    return lang
}

/// Register puppet language
public extension HighlightJS {
    func registerPuppet() {
        registerLanguage("puppet", definition: puppetLanguage)
    }
}
