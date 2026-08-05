Received: from mail-wr2-f2.google.com (mail-wr2-f2.google.com [74.125.225.66])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE89429CE0
	for <criu@lists.linux.dev>; Wed,  5 Aug 2026 16:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=74.125.225.66
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1785948636; cv=none; b=jJD6KflG+n7kI/5M1NrCv3ZQRKvsGsOIFyiw58lB14nDS3vEErmIt6RziL5E/iPCMr+q/3SWcvcbBaAd3VMP9puUiQNCRss8K3eXKMWUKqPAaXPClsOqOSC/1btWuZx+6vfZv5tbuKPXnqvgBosGi+zxqoXvrP4F6s0GkHR6W0Q=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1785948636; c=relaxed/simple;
	bh=BszZ6KBeKZ6Qg3CtgvJEAnRrVNmYR4/7gcB+znjO7EI=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=RZpXd/NU1Rq5sAAcjhfdCQ3G9LDjl1ukEbZdw2+/fEQ1X8PRVjdWwaZAThNIMLp03AYdT/VHT25v8XQS2d50YnJsv3MLH7Hvk/zhEmWcchv+pN87mre7FJcMLdO3NEq2JEr7B+fYZqV4nLusnsuvlvGKaAC6OzWb3Z+2oA+v/qY=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com; spf=pass smtp.mailfrom=suse.com; dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.b=EqiCPOn0; arc=none smtp.client-ip=74.125.225.66
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.b="EqiCPOn0"
Received: by mail-wr2-f2.google.com with SMTP id ffacd0b85a97d-47f7f93b3d4so222235f8f.1
        for <criu@lists.linux.dev>; Wed, 05 Aug 2026 09:50:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1785948632; x=1786553432; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d+VuNurPstAmXmltuo2GrH5As/aKoCfWEX/g2T2jGFE=;
        b=EqiCPOn0ErFHvD8Aqb9uCoVTSMleR8CHG6j1miVYVlnYfz8xtKv77S7El7/q+VpDur
         n1surGiA9b9N6S3Vo8hJUzfX5E8W0KXLvndApY3yU2gwwERLbRibZGyImkK6u5hsJlwh
         bDK76/0KBdCjqijFuaPQKQ1NUoruOYSzUwgc6saKVt3L7S39yMGssKmFeX5SVU9JoBd9
         ThcSFUYQQGbbJDtJOq/2z4q7uVaXpvMJPXEonFymjs8IzAbWOLqAO0z/OHctVLONopg1
         Jg6rzyKM0kzQwlQz6I0CxQOlxO6QSUu0EoBUcrxetOIXLwl9265WJ59ryANaH9pNT/8m
         shSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1785948632; x=1786553432;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+VuNurPstAmXmltuo2GrH5As/aKoCfWEX/g2T2jGFE=;
        b=qmjupFhvjBMbNDYtbQVjR/z597BfdiEceIkUXlaYAJD+IL0UARtJfO7X9zSKFpCzvW
         kjC9X1eGjus79dfcKE81sMEtOkV0XDAhRHZS6QE1EmIy9gPJ6qwQ9F3hw1fFU1DIba9Z
         DT8tGlbOMhNNkypNNiYNbGgOkNjAJvAs2quFykrYNn1Z++PWSd8osgFRipSZYxfCVSL0
         BidMklecoiZoWk082wUwxz7oRZCf+Pcs+3WrRnw/L7xr3N0DgdCTba4z2h+QGXfPLejB
         zs18lth1wDbPOuHdnd+Y7FmvwUZEUNgW5VC7+Ov7DGQ7IneRZ0lUS9fbciffRWbvFgEd
         sJew==
X-Forwarded-Encrypted: i=1; AHgh+Ro7rfunJ1uOOVWakIPWQalgXC1SjDLeaG0oHs2XgYW4x9JfGgFWf/dyylYgDnhcHISJU+YE@lists.linux.dev
X-Gm-Message-State: AOJu0YwUk7JkShKE1Yfb7T3ssAp794UFMmpW1Uk2DTCqfngZq9rV0vD4
	6JqGL0fs6rR+SSE2h1jqgrdQSqANRq6NbYL/Nyy0I0APg0WCsdInpaEPNd99F4AycJo=
X-Gm-Gg: AR+sD113wYKx7HmXY6KUA5jCL7KHYU/EE/M/AIi/lqY9+f4Z/nszlHHhNfFABOltaKY
	nRQl4pCloKq4kM6pfM3fXVn0SYAeNSZoU0gvAtETxX8kBmB0lNKC9WzzpsDf1+ZSkBNoOLmzpPD
	018qRlhhPbwNeXIpc8NiqDdPZrlCIuqmIhUDH3tXcF1ttizACehABuVbT4VI2aOYhPdy4F5rVu5
	Mh+XWRk0otR7+vLV/1IqrB1ZptJBf5+oN2BVnMyYE17N/7CYJG5S6eaFM4haLmc2ssE9x4PHiHo
	ljjRPvmFhirpMKPdhOlbhdQUP24ceqKSE1wI1GxcP1L9cLLVR8W57muXWdjPskNgdGfi22tn4F4
	sEAzk707Q9b6lt4cVml62+PwM/SmQG2mEN7w4vhynqGHFO0z0mxmXkQgwKSP5N0SOo/vSo12/IA
	azDWKVg6ybwBUPYqId02NcgnJ4GiiyOul9SH3DYC/mNIp8hQvJFwrdMCoJexG1yWBW
X-Received: by 2002:a05:6000:d4f:b0:47f:9d0e:f8f with SMTP id ffacd0b85a97d-47fec627a65mr12452020f8f.26.1785948632621;
        Wed, 05 Aug 2026 09:50:32 -0700 (PDT)
Received: from localhost.localdomain ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-47febf7e5bdsm9821153f8f.0.2026.08.05.09.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 05 Aug 2026 09:50:31 -0700 (PDT)
Date: Wed, 5 Aug 2026 18:50:30 +0200
From: Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>
To: cgroups@vger.kernel.org, containers@lists.linux.dev, 
	criu@lists.linux.dev
Cc: Kamalesh Babulal <kamalesh.babulal@gmail.com>, bpf@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, linux-integrity@vger.kernel.org, 
	lxc-devel@lists.linuxcontainers.org, fuse-devel@lists.linux.dev, 
	=?utf-8?B?U3TDqXBoYW5l?= Graber <stgraber@stgraber.org>, Mike Rapoport <mike.rapoport@gmail.com>, 
	Christian Brauner <christian@brauner.io>, Adrian Reber <adrian@lisas.de>, 
	Kamalesh Babulal <kamalesh.babulal@oracle.com>
Subject: Re: [ANNOUNCE/CFP] Linux Plumbers 2026 Containers and
 Checkpoint/Restore Microconference
Message-ID: <anNn1INJrRef2ViZ@localhost.localdomain>
References: <7959ba0b-c39d-4cb3-8269-482d1d593257@gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="7ozpukrxhw32oga7"
Content-Disposition: inline
In-Reply-To: <7959ba0b-c39d-4cb3-8269-482d1d593257@gmail.com>


--7ozpukrxhw32oga7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [ANNOUNCE/CFP] Linux Plumbers 2026 Containers and
 Checkpoint/Restore Microconference
MIME-Version: 1.0

Hello.

On Thu, Jun 25, 2026 at 09:25:58AM +0530, Kamalesh Babulal <kamalesh.babula=
l@gmail.com> wrote:
> We are pleased to announce the Call for Proposals for the Containers and
> Checkpoint/Restore Microconference[0] at Linux Plumbers Conference 2026,
> taking place in Prague, Czechia, from October 5 to 7, 2026.
=2E..
> Please submit proposals through the LPC 2026 abstracts page by August 7:
>=20
>         https://lpc.events/event/20/abstracts/

Just a quick reminder that the CfP for the MC [1] topics is just around
the corner. There is a chance to bring up topics of _your_ liking.

Regards,
Michal


[1] https://lpc.events/event/20/sessions/267/

--7ozpukrxhw32oga7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJEEABYKADkWIQRCE24Fn/AcRjnLivR+PQLnlNv4CAUCanNp0RsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMiwyLDIACgkQfj0C55Tb+Ajh6gEA+JVKvBO47pbrAwGAdZKn
odfo4fAHSl0NLd8LTjOZA9ABAPg+Z9QFz4yhF4juz/IqW3AL7DcP/4GylW4G2PcG
K90I
=KTnA
-----END PGP SIGNATURE-----

--7ozpukrxhw32oga7--
