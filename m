Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1412FF65F
	for <criu@lists.linux.dev>; Thu, 14 Aug 2025 04:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.216.52
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1755144544; cv=none; b=Hmc5WQlLKCwVxxJTgSDInTHB2UHClocD9fkUxG78NExEwMAzJrFRRr4itpZfUBrvsMJ8ISYs140vV7vcpUbU9wwM6kCPyuxq1+MUXiK+u4eKgn5rqVIYqDm0VfS4c0Ohj3ZLrxeqgiUz1ojJiVjEIc1mWT6/GJHVMD87SKsDth0=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1755144544; c=relaxed/simple;
	bh=KMepZn3j6P2ZdrPCrd3OUv6DxkECDXp1XE6iQNQmjwM=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=DrlH52zxyC2riVGNSPnI1mvWVCjfELxB453J9ctTmKYAGas9r8je0Q/WMO3MDsndOeeRmBCeY7j5FGMQdtdfdZnIJRjpxf4G49gnGFi6D/yjdkzLCCNilX9Y8mFYmaZlrPGhHavu4CmxLdAyb4tIp4xV8KowQoOr45SBCCeDG/4=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=VOQxxeIT; arc=none smtp.client-ip=209.85.216.52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="VOQxxeIT"
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-32326793a85so518885a91.1
        for <criu@lists.linux.dev>; Wed, 13 Aug 2025 21:09:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1755144541; x=1755749341; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=3PU+08Hj7IdON/EOEoKrMGF/qgHczkSyXAOKfclSXjI=;
        b=VOQxxeITz6kza7BRFfboGSooal4TdYMFULzp8ulnYYYmV/vaBS/JMnLrqQUIOVlbcB
         tk5zVeDgkcKbDzKYJVDaNRrNWyfyUrLPRnZytIOu4TsBmoDUrjXV2zT8/V70IRNLaxh1
         ue5klSDdmUKXF0yWLdh+JnrFfJQXg/McEGcgeDiDa3v0JIYx5m9dErz/0CwWJx7Pmrrc
         agG4e9CG12VbrOMNZrS5SPzYud9ecnHhne4mkeTYz4uJnCWLRVPIi0XF5xkWqUl2KKZ4
         VOPRb5mLtnoAqBtRIwLYHo1uHkMT4msVZS8cxaON4LGklq2e0EUgFKnfVaZj1RI+f6a3
         P8Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1755144541; x=1755749341;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=3PU+08Hj7IdON/EOEoKrMGF/qgHczkSyXAOKfclSXjI=;
        b=UGzn+lI1H4OO8EXeYMrnD5zieLtazUCOJMr7yfgrNx8h97A+HetdYNi6GHlYkBetDU
         D1Cejamrf7WIMMeMx1Rqxcw3GK9cthxcUh8jRSdT3y6oM3AsZGf2QlC/hFFdrvkNSQpA
         jpwHzHCmhoiwTBRDx5G5DtnW8JqnLmPSwH4xoERGKg+9FZgY0NqGylk/8Q2ncSHbq5Z8
         Yg6xP08QdvTqi12nuBz0NMXfYoLv/5dctLo0RXkoMz8HIfuuwS1DiQOYNBa+A+vtQnI7
         Q6TK33cvlpLvjQpd3q5ldpHDGSrswJ8lqrh8Lxz1R2Z6yc5vgRr/iHSKkrrnZrYSofnB
         5Bhw==
X-Forwarded-Encrypted: i=1; AJvYcCVm3NnBMXyUuDM3GatntTbAPYbI0wPmDMSvdrOIfmVgM3WVwbplfDyXyksTKoy2fLTOUOsf@lists.linux.dev
X-Gm-Message-State: AOJu0Yxe9yYaqd5/huQciD6bhK3R759sPuZFr0Pf+wpUv4kTNDn1+B2k
	15APTo8lHgCJORR9LtYtYDmgdjHGOUzSzu+iBAO92OjoU5hY+B7h0ze9pBdVVuv2RaWXWoCQzJz
	u6qy8T5XlcoHcjYOv1k5C64zF3K2+7pM=
X-Gm-Gg: ASbGnctgI6Ehp53Sr9a/MCYPXc8U1fuqSjHLzF9xEbyIo6+3jts5+dfFDNEmmMWMQHl
	TlBY3CGx9oWwSXJ/WqrSfgb4x0K3W8VFWv+sgJ2JL1KVu3PXqwTtJMiPv5Muge0dtCmeELMrzG2
	ge+wb3hcmz3bF3nWruZHBs8mZ+UE2eoS9nxJ/PjsU/XCLv7GZSuuo0NQRNX54dZuWWEf/sKkHYM
	1Mi+iTF+A==
X-Google-Smtp-Source: AGHT+IFysmNLgAgYG7lYtdrse3SHf122YqK9Usgrv1wtEBz9XZQh06wjpzoMvbc7m9/dJU9UOsdStJIh39nzZi+htsI=
X-Received: by 2002:a17:90b:2248:b0:31f:9114:ead8 with SMTP id
 98e67ed59e1d1-32327a76babmr2707556a91.6.1755144540852; Wed, 13 Aug 2025
 21:09:00 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CANaxB-xXgW1FEj6ydBT2=cudTbP=fX6x8S53zNkWcw1poL=L2A@mail.gmail.com>
 <20250724230052.GW2580412@ZenIV> <CANaxB-xbsOMkKqfaOJ0Za7-yP2N8axO=E1XS1KufnP78H1YzsA@mail.gmail.com>
 <20250726175310.GB222315@ZenIV> <CAEWA0a6jgj8vQhrijSJXUHBnCTtz0HEV66tmaVKPe83ng=3feQ@mail.gmail.com>
 <20250813185601.GJ222315@ZenIV> <aJzi506tGJb8CzA3@tycho.pizza> <20250813194145.GK222315@ZenIV>
In-Reply-To: <20250813194145.GK222315@ZenIV>
From: Pavel Tikhomirov <snorcht@gmail.com>
Date: Thu, 14 Aug 2025 12:08:49 +0800
X-Gm-Features: Ac12FXwDKf6o0FeR-M8ho-Ad58OjJloPtXu94TLN21ukCAu7DxWTnnpglJ78QYM
Message-ID: <CAE1zp77jmFD=rySJVLf6yU+JKZnUpjkBagC3qQHrxPotrccEbQ@mail.gmail.com>
Subject: Re: do_change_type(): refuse to operate on unmounted/not ours mounts
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: Tycho Andersen <tycho@tycho.pizza>, Andrei Vagin <avagin@google.com>, 
	Andrei Vagin <avagin@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	criu@lists.linux.dev, Linux API <linux-api@vger.kernel.org>, 
	stable <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Aug 14, 2025 at 3:41=E2=80=AFAM Al Viro <viro@zeniv.linux.org.uk> w=
rote:
>
> On Wed, Aug 13, 2025 at 01:09:27PM -0600, Tycho Andersen wrote:
> > On Wed, Aug 13, 2025 at 07:56:01PM +0100, Al Viro wrote:
> > > @@ -3347,18 +3360,11 @@ static int do_set_group(struct path *from_pat=
h, struct path *to_path)
> > >
> > >     namespace_lock();
> > >
> > > -   err =3D -EINVAL;
> > > -   /* To and From must be mounted */
> > > -   if (!is_mounted(&from->mnt))
> > > -           goto out;
> > > -   if (!is_mounted(&to->mnt))
> > > -           goto out;
> > > -
> > > -   err =3D -EPERM;
> > > -   /* We should be allowed to modify mount namespaces of both mounts=
 */
> > > -   if (!ns_capable(from->mnt_ns->user_ns, CAP_SYS_ADMIN))
> > > +   err =3D may_change_propagation(from);
> > > +   if (err)
> > >             goto out;
> > > -   if (!ns_capable(to->mnt_ns->user_ns, CAP_SYS_ADMIN))
> > > +   err =3D may_change_propagation(from);
> >
> > Just driving by, but I guess you mean "to" here.
>
> D'oh...  Yes, of course.  Fun question: would our selftests have caught
> that?
> [checks]
> move_mount_set_group_test.c doesn't have anything in that area, nothing i=
n
> LTP or xfstests either, AFAICS...

Yes, selftest is very simple and is not covering userns checks.

>  And I don't see anything in
> https://github.com/checkpoint-restore/criu
> either - there are uses of MOVE_MOUNT_SET_GROUP, but they are well-buried
> and I don't see anything in their tests that would even try to poke into
> that thing...
>
> Before we go and try to cobble something up, does anybody know of a place
> where regression tests for MOVE_MOUNT_SET_GROUP could be picked from?
>

Basically each CRIU test that is run by zdtm (if it is in ns/uns
flavor (which are most of them)), tests mounts checkpoint/restore. And
each test which has shared/slave moutns leads to MOVE_MOUNT_SET_GROUP
being used and thus tested. We have a mountinfo comparison in zdtm
which checks that propagation is topologically the same after c/r.

But, yes, we do not cover userns checks, as in CRIU case, CRIU is
expected to run in userns which has all capabilities over restored
container, and should always pass those checks.

JFYI:

The use of MOVE_MOUNT_SET_GROUP in CRIU is well-buried in:

https://github.com/checkpoint-restore/criu/blob/116e56ba46382c05066d33a8bba=
dcc495dbdb644/criu/mount-v2.c#L896

  +-< move_mount_set_group
    +-< restore_one_sharing
      +-< restore_one_sharing_group
        +-< restore_mount_sharing_options
          +-< prepare_mnt_ns_v2

This stack already has a set of precreated mounts and walks over their
sharing groups saved in CRIU image files and assigns them accordingly.

And we have a bunch of tests with different sharing configurations to
test propagation c/r specifically:

git grep -l "SHARING\|SLAVE" test/zdtm/static
test/zdtm/static/mnt_ext_auto.c
test/zdtm/static/mnt_ext_master.c
test/zdtm/static/mnt_ext_multiple.c
test/zdtm/static/mnt_root_ext.c
test/zdtm/static/mntns_overmount.c
test/zdtm/static/mntns_shared_bind03.c
test/zdtm/static/mount_complex_sharing.c
test/zdtm/static/mountpoints.c
test/zdtm/static/shared_slave_mount_children.c

It should be enough to run a zdtm test-suit to check that change does
not break something for CRIU (will do).
