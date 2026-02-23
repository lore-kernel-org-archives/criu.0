Received: from mail-pj1-f67.google.com (mail-pj1-f67.google.com [209.85.216.67])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09C628134C
	for <criu@lists.linux.dev>; Mon, 23 Feb 2026 14:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.216.67
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771855999; cv=none; b=BqN+DWK41Wsij+q/2hmEzC+5ApbsDGMW2/lMyClygwDEPY63zhuO1HnmUdkyKRESyst5MDQptwJMpzCyf4zqQx/U5l2GwGPK1C+CXYIuVTzpW8aj06+rJaUzvvSXB/efwTZHJQJWaZq42qpRVwwKo6swfSSEqtxpMQbHnSUjdDw=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771855999; c=relaxed/simple;
	bh=ZJtC3FDug6GwTbgLmwt1ZJwyohNX22MnvVuo5NuozfA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Ce7eOIhTMU3FZm4b3gfOfzNg0jpASq5xYulYmZNpE9HGt/DBVo+LLO0g2lt/0FuQiFbwl89BkbXMKzKjAdd21qYwRRoS+VJUAYtzAyJotd3nQOsYTyFwtpwcR+i9mS1IENSAh4mg9Si4iICMiDHySorURgTUDWXU4IFQ6W6XzJY=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=gC4Eb+cH; arc=none smtp.client-ip=209.85.216.67
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="gC4Eb+cH"
Received: by mail-pj1-f67.google.com with SMTP id 98e67ed59e1d1-3562258142fso2444060a91.3
        for <criu@lists.linux.dev>; Mon, 23 Feb 2026 06:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771855998; x=1772460798; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=9G7DmoijMxl3yMGRQlxMeHtefSDJwV8Nl76N+tV6wBc=;
        b=gC4Eb+cHfb6sYuTRUTCYv4jmzuVZayf9am6V43G4ueTAD9QGSVoSkcfkKNQWy6yS/F
         Fa1pvJdi4kTBpIAGRt9sbFcfN5/b+j5JV4B9kMTpSWeqWkRF3EosxxS/LZ7DY6NAt7e+
         qE6YPv7TxQBy4+UV8B1vAlxHKT289VFO90SZAeJDYpuCOASVbzJfm0HWjWWLBEIV/1OT
         m16KhSsL8pnEesUHEvf5qS4BdxQYeq10vBjm3cvuCyqaSFdPGsuVm16CppSXFVkzfQgU
         rqKzQjYbAmuP9QydJPLErSLynLRYuI2K3aHcF9XZ4rxnAxd8QpmP1Mab+5hu3mbJ75n0
         JkeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771855998; x=1772460798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=9G7DmoijMxl3yMGRQlxMeHtefSDJwV8Nl76N+tV6wBc=;
        b=h+Zvp90SeijJ1xt/tMaENRzlCwyv4ljaimBeNQa+WNJgdPl7dmKanncyi7zlNf8bsU
         bgGcOdMf29JFg6hkkyM5IAm01vBBMX0ZGusdefHmoUpPAwor4xOyNFGOhkKMz8Xb8EN+
         0d3zoc+NNb9pVXD3jTv3PWOBpgsHZxZ5We84uv8JElbNXVzD+coShz5YZuun+ShdRvMB
         8kV++O6f2zKcz88vKJjHMkqw7ALXy6yt2HvXK21W0nFusS2AoVRqHA/BT4whYEd+eYMg
         /za1F3O3lj5edPRGTHLwNoDAexWJgCTRZuJZ0PeTa+L8I1fklw+pTRdTbyAUAof/nJB8
         5jTg==
X-Forwarded-Encrypted: i=1; AJvYcCX4BskDAvyeQgp3bnb6GKArsziKPfNQKMbWVJXBJXe2Pf+/fne44pR6gghNdyXDP29qcOEk@lists.linux.dev
X-Gm-Message-State: AOJu0YxKO6i8jK4S+C51F/N0CW/23m8vUuOTvlTYyKHjBcmbeIE14dwT
	9j4UgaCT26M8s2ARrqaflb6MU11PFv/363THqCYbJaNat8xH5TErwPXl
X-Gm-Gg: ATEYQzwe+JdZwJMlYkmkjDValuk9l83+/ZEZQHKJOvFgPiWy9NenNqaS0mDLFw4NHE6
	5R9Rf1LOLvSiBrq29n+DyNmOhyf3KAszMk6wzUe9iWASgjAavJWIJk5sqc9yGzRzgapngqjj0QF
	APEoik6ZLoXkztcHVDvvtvqeYstrhfAJNFBcJbh+rTcAk0ufftEhAmUWEf8qTH/2jvc6a4CIKnA
	HpyvC5L21qzrzFRAI6AOdi0bSIr/sh7asJGG6QKBqgEC2nHDpqDLIxYpPRH7VMac9mhiVKnRCsh
	4q8lU0vJ+Xu7x7yjYSYNab6YCWcfTlUMiACg1QtjNI/FK5MKUjCTOpTo0cn9eL9mDGz1J72AjuB
	bRuTeyYrxZBhu6r27tuvinQ7GUVnBNgsPlWkCWwXmY0Dv6T4cZt/2YBspzs1CCrXkAUjGewsU3p
	GSyPb96CA0V4F5ij5ggA8j/15w454J3UMBYnwXYZi98XEQseUyft7TSVI=
X-Received: by 2002:a17:90b:3fc4:b0:354:aa76:8283 with SMTP id 98e67ed59e1d1-358ae7c948emr7594864a91.3.1771855997909;
        Mon, 23 Feb 2026 06:13:17 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-c70b71a75e7sm7214260a12.14.2026.02.23.06.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 23 Feb 2026 06:13:17 -0800 (PST)
From: Bhavik Sachdev <b.sachdev1904@gmail.com>
To: alx@kernel.org
Cc: avagin@gmail.com,
	b.sachdev1904@gmail.com,
	brauner@kernel.org,
	criu@lists.linux.dev,
	jlayton@kernel.org,
	josef@toxicpanda.com,
	linux-man@vger.kernel.org,
	miklos@szeredi.hu,
	ptikhomirov@virtuozzo.com
Subject: [PATCH v2 3/4] man/man2/statmount.2: Document req.mnt_ns_fd
Date: Mon, 23 Feb 2026 19:40:25 +0530
Message-ID: <a250e5c44e03428b5817ee863ebe6b47977ec9ab.1771855680.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aZt6WFt5uATpgPDY@devuan>
References: <aZt6WFt5uATpgPDY@devuan>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document the new mnt_ns_fd parameter to struct mnt_id_req.

req.mnt_ns_fd can be used to query for a mount in a foreign mount
namespace.

The mnt_ns_fd parameter description is based on this commit message [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=9020d0d844ad58a051f90b1e5b82ba34123925b9>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
Message-ID: <6577568b31ba8700214af1696d740d3b6aa1869d.1771855135.git.b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 843293e43..816ddc24b 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -24,6 +24,7 @@ .SH SYNOPSIS
 .EX
 .B struct mnt_id_req {
 .BR "    __u32  size;" "        /* sizeof(struct mnt_id_req) */"
+.BR "    __u32  mnt_ns_fd;" "   /* fd of mnt_ns to query the mnt_id in */"
 .BR "    __u64  mnt_id;" "      /* The mnt_id being queried */"
 .BR "    __u64  param;" "       /* ORed combination of the STATMOUNT_ constants */"
 .BR "    __u32  mnt_ns_id;" "   /* The id of mnt_ns to query the mnt_id in */"
@@ -74,7 +75,9 @@ .SH DESCRIPTION
 To access a mount's status,
 the caller must have CAP_SYS_ADMIN in the user namespace.
 In case of accessing a mount in a foreign mount namespace (specified via
-.IR req.mnt_ns_id ),
+.I req.mnt_ns_id
+or
+.IR req.mnt_ns_fd ),
 the foreign mount namespace should be child of the current namespace.
 .P
 This function returns information about a mount,
@@ -97,6 +100,16 @@ .SS The mnt_id_req structure
 it should always be set to
 .IR sizeof(struct\~mnt_id_req) .
 .P
+.I req.mnt_ns_fd
+can be obtained from
+.B PIDFD_GET_MNT_NAMESPACE
+.BR ioctl (2)
+operation or by opening a file descriptor to
+.IR /proc/ pid /ns/mnt
+and is used to specify a foreign mount namespace in which to query
+.I req.mnt_id
+(Since Linux 6.18).
+.P
 .I req.mnt_id
 can be obtained from either
 .BR statx (2)
@@ -372,6 +385,13 @@ .SH ERRORS
 .I req
 is of insufficient size to be utilized.
 .TP
+.B EINVAL
+Both
+.I req.mnt_ns_id
+and
+.I req.mnt_ns_fd
+were set.
+.TP
 .B E2BIG
 .I req
 is too large.
-- 
2.53.0

