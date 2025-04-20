//go:build !windows && !plan9
// +build !windows,!plan9

package main

import (
	"fmt"
	"os"
	"os/user"
	"syscall"
)

var userCache = map[uint32]string{}
var groupCache = map[uint32]string{}

func userGroupName(fi os.FileInfo) (owner string, group string) {
	stat, ok := fi.Sys().(*syscall.Stat_t)
	if !ok {
		return "u", "g"
	}

	if owner, ok = userCache[stat.Uid]; !ok {
		owner = fmt.Sprintf("%d", stat.Uid)
		u, err := user.LookupId(owner)
		if err == nil && u.Username != "" {
			owner = u.Username
		}
		userCache[stat.Uid] = owner
	}

	if group, ok = groupCache[stat.Gid]; !ok {
		group = fmt.Sprintf("%d", stat.Gid)
		g, err := user.LookupGroupId(group)
		if err == nil && g.Name != "" {
			group = g.Name
		}
		groupCache[stat.Gid] = owner
	}

	return
}
