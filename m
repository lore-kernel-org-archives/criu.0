Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5F38C1F
	for <criu@lists.linux.dev>; Mon,  8 Dec 2025 16:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.128.51
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1765212532; cv=none; b=uATfr57HK8Z5A2kL6KCKsD2qIKmxurp8i5OV+OvlkhyTh/pkiQq9cUI6JbJ+M7N2JqubwzvNwq7xK6rOWFMPtblYBCIUrX8eiYw3Snq5zYTtK6PCOle0+MbXZ1hvI/JLXjWST7hLo/oaWJNIz+vtH4QQGxj7YW/JBdAfV6ZuLPY=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1765212532; c=relaxed/simple;
	bh=NGTtmc49qGm8JmqTcihsC/mRcolGTztLq1MYlXidkeo=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Tss8ea1A4TrW4rob0v4lr2mIUZ17BcWhyVRPZgEZJH61/cMaF0WMROmSePLD58p7uFG5GH5o4lwTC4jbMr0kRzQuKBcL+KOm3CDm8UCyFAJrKm/fzQUhDSy1xs0V4AOe87dT8Tjumn3CC3FUF16CloDP5Eb5cJOv8MSMBNZnW40=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com; spf=pass smtp.mailfrom=suse.com; dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.b=BlkkdXRs; arc=none smtp.client-ip=209.85.128.51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.b="BlkkdXRs"
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-477b1cc8fb4so33014315e9.1
        for <criu@lists.linux.dev>; Mon, 08 Dec 2025 08:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1765212529; x=1765817329; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:mime-version:references:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
        bh=NGTtmc49qGm8JmqTcihsC/mRcolGTztLq1MYlXidkeo=;
        b=BlkkdXRsx9z00FbvDzOhEX6zmgP1KCVRay+Ko3zJK3wjt4hUfUJEJOYqYeFQpm6sUN
         rA0K+v5TWwxzwtppfMHa4cOOf/qfZODyzpk7mq9v2voDKoUXz1CYo5e6hGJnDqXVUe4/
         Iqu45xWtzvqPvdHF5utsyjZDC+9+8dI9g7Sp5yGSK6Uv+NR+XrDs0pRdXWqgMF4EHS5u
         N5m/Oj4PvUEdycejeBngTy8gF/rz5WyYMnQxDQZRXlNGyHbTgSLuNR+aS92zddQhiRC8
         z5vCOAqxrVLQl506N6zxpV0F4ApiuXpG9LMC/+O67rqCRzpJdfIFRQu89PZHu9sYjROx
         +QxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1765212529; x=1765817329;
        h=in-reply-to:content-disposition:mime-version:references:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=NGTtmc49qGm8JmqTcihsC/mRcolGTztLq1MYlXidkeo=;
        b=f118N8A4lr9FJUCDZ0B04kZ3QJCIgnIv/kYLacxQ+IElTbWt83xBrUA8H/x49ILO1M
         BSZ1Kwobwtb8UyFAcidf/gOvrwfQUTzPedfGHEv+Qm2L/FU12Ok/TflQwhuuPOZnXAxX
         5XYAMFUteMMaMWu9h03A22QMQ+7r2ZwV0L/UZN65K4kdX5tt89EZ5ofrtE2kXxGTDmdf
         excK6PuhQbFLElGu5nWdexStKbtwX0sCda13jfP5us87ufpTWgvNyrvXr+W2BjFnm/nK
         RpVeH9Dc30LtfB0mlP8fy8sq1J7sI5ZMVgR7DPwK18aHQxMpdJcK/GPsc9lLH2AG+bVW
         iSGg==
X-Forwarded-Encrypted: i=1; AJvYcCVGPnENKKO9KSrCUUiKxZxT3YNy5dp+tpJdM6MIiSEQTuNe/+ksBaPKNT/3TfW5vNTnYSOg@lists.linux.dev
X-Gm-Message-State: AOJu0YzkelhE/UfQerzxC+Smz++pGjofSSEUCrzYmHK2ZvySbtoeoIQW
	zLRVlcZ2UG/WfLZrP98T0WNdVifbzd3jYo3hO3kZb825aWp96CnyNM4AmoMvrw8225Y=
X-Gm-Gg: ASbGncsjdLz6OezLcyh9dX9BXicAEaD38szv8fmLq/442b6nvr3QujLm4NP4zpazBXm
	NyQuDPVsQd9fUSAsuTCx/AcvszHfJMPUSCHHTk/NvU/bo3/00XrR2cIphpZNJKy8prFz+Eafaz+
	WnN366KHa8JwXhtlupfcTVajOyCU1Tp1lC07+JAhzsEu6vSaDshWatjywQTKpUeLAUuaGu+mSeo
	xOzHv+R92TLxo/1ldJizUHHBCsa2Q9nvVtiyIMsFhnPCLbSTavuLJjIliAZbVc85SNkws5D2oxZ
	tORnyMKi+/2n4BVYjxpTClOvHhKsO84o7b8xEIvQdp5tI/TrXWnr1jq7144prudTCq1hrTwjnVE
	giSAnjT4a/pvJ4gUZ675tmbOGrmQAD3ccZXNAlJUJIKscnF/omdAbULHMjuMvjxZXz0t5WfGYy4
	R2jY661hvGbPeO/NvsU66IKh767L1OkdQvEShFN8yBXg==
X-Google-Smtp-Source: AGHT+IEsJ/iSaDvwNh18lu2wFHnkomxJ8Hvg1XZtgMMg6hpjOz1LIBWnTk3op1li+CYOfSPEkMphCw==
X-Received: by 2002:a05:600c:1552:b0:477:73cc:82c2 with SMTP id 5b1f17b1804b1-47939dfbb50mr84510895e9.9.1765212529294;
        Mon, 08 Dec 2025 08:48:49 -0800 (PST)
Received: from blackdock.suse.cz (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-42f7d331e62sm26750068f8f.35.2025.12.08.08.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 08 Dec 2025 08:48:48 -0800 (PST)
Date: Mon, 8 Dec 2025 17:48:47 +0100
From: Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>
To: Andrei Vagin <avagin@gmail.com>
Cc: Chen Ridong <chenridong@huaweicloud.com>, 
	Andrei Vagin <avagin@google.com>, Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	criu@lists.linux.dev, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vipin Sharma <vipinsh@google.com>, Jonathan Corbet <corbet@lwn.net>
Subject: Re: [PATCH 0/3] cgroup/misc: Add hwcap masks to the misc controller
Message-ID: <6dmgfe5vbbuqw7ycsm4l2ecpv4eppdsau4t22kitjcjglg2gna@dyjlwhfhviif>
References: <20251205005841.3942668-1-avagin@google.com>
 <57a7d8c3-a911-4729-bc39-ba3a1d810990@huaweicloud.com>
 <CANaxB-x5qVv_yYR7aYYdrd26uFRk=Zsd243+TeBWMn47wi++eA@mail.gmail.com>
 <bc10cdcb-840f-400e-85b8-3e8ae904f763@huaweicloud.com>
 <CANaxB-yOfS1KPZaZJ_4WG8XeZnB9M_shtWOOONTXQ2CW4mqsSA@mail.gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="qhatuyfusoefghqk"
Content-Disposition: inline
In-Reply-To: <CANaxB-yOfS1KPZaZJ_4WG8XeZnB9M_shtWOOONTXQ2CW4mqsSA@mail.gmail.com>


--qhatuyfusoefghqk
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 0/3] cgroup/misc: Add hwcap masks to the misc controller
MIME-Version: 1.0

Hello Andrei.

On Fri, Dec 05, 2025 at 12:19:04PM -0800, Andrei Vagin <avagin@gmail.com> wrote:
> If we are talking about C/R use cases, it should be configured when
> container is started. It can be adjusted dynamically, but all changes
> will affect only new processes. The auxiliary vectors are set on execve.

The questions by Ridong are getting at the reasons why cgroup API
doesn't sound like a good match for these values.
I understand it's tempting to implement this by simply copying some
masks from the enclosing cgroup but since there's little to be done upon
(dynamic) change or a process migration it's overkill.

So I'd look at how other [1] adjustments between fork-exec are done and
fit it with them. I guess prctl would be an option as a substitute for
non-existent setauxval().

Thanks,
Michal

[1] Yes, I admit cgroup migration is among them too. Another one is
setns(2) which is IMO a closer concept for this modified view of HW, I'm
not sure whether hardware namespaces had been brought up (and rejected)
in the past.


--qhatuyfusoefghqk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJEEABYKADkWIQRCE24Fn/AcRjnLivR+PQLnlNv4CAUCaTcBbBsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMSwyLDIACgkQfj0C55Tb+Ai8MAEAyeSN6KCarnIABEa5QMqm
oISbZ1p14CvmHATzKA1bOyEBALyv5+on7iSaLxmoTq8ygkMxgB3VKwZP81DcFFDB
DEQF
=v5da
-----END PGP SIGNATURE-----

--qhatuyfusoefghqk--
