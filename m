Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB4624728B
	for <criu@lists.linux.dev>; Thu, 24 Jul 2025 23:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.160.51
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1753400322; cv=none; b=i6JuSDXbqK3Kyx3tEAjUuC8/r+eCs+F0yEhCj0r5q6aG+N9FUJmykNd6ElRYBtInhUZephRYQrJxTNJvYOL+mnSAMQZgViT/MsxFGSB+gNOyKZVBxcHqHfGSYcGjKgIOOag6ZWjM3DRAV06Rv5p+jDK1yv+SfAC6DUv8LCLT5rE=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1753400322; c=relaxed/simple;
	bh=pXdNxE9tpLip9SvGV3VJ6bsDBur/3UfJOhcasaTCFrI=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Ckss1p8KxJQqxjimNvFXV5rUumpfdhO88UEveOcj+aGeD+9cCH1TjyRAr3qQVRbvN25sKAp04uzZQ3+76XbSBLHstPJVYB/uJNvs5MrKaQtf1aA8CgZswZUG3AXBoP77O+JDGBA1RGYHDZsn16Ip71uw7jaed4q9VdhSudlQa6I=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=dNJ47XGW; arc=none smtp.client-ip=209.85.160.51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="dNJ47XGW"
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-2edec6c5511so1082932fac.2
        for <criu@lists.linux.dev>; Thu, 24 Jul 2025 16:38:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1753400320; x=1754005120; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=pXdNxE9tpLip9SvGV3VJ6bsDBur/3UfJOhcasaTCFrI=;
        b=dNJ47XGW0wFwWFWfGilThxrEzfAeg8HY6WXWlaM2ZWasKh1Zq7FIeqd18MrfWDwkIF
         T8M9DXZ7COsrRa4+Spq/jACsNdqTcTMPDp2TMLEHLZDbFJ6ikXaQgHvuXZU9w4lSHG9c
         vn5gATdI3L9ROKVmgBBK4Tyf3gOBQ0HwWiD/O7XEIFU9K8nHQf7pImYeqLtOtrFBgDoV
         pqgrwkvvasTE7w18ExbaxSM9CAA7xdCZgi/9EzRw31XkKAzj0eB3SUYKY3DMS1TRCxOd
         q2Ykr18p6iMdanhzGJSmAFg6sJRBaIXO628nQycEqcdZD1d1/S9vPke2+Z6TRzN+EeS2
         L49A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1753400320; x=1754005120;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=pXdNxE9tpLip9SvGV3VJ6bsDBur/3UfJOhcasaTCFrI=;
        b=i6Ls6xueR3g+1Sw1ts8h47WbYZvKEuKSPDSHUvTm4rP9zYiM9GaJk7UMJUi2uHMvox
         eoMMG7c+A6uhuhOAK8yGR+ZOvJVb8eQ85gMyks6OG4GOUSJvrufKn3IH47DYzigPUawn
         0+K9XUb8rLO4Trh2vHkQLwBExj8lFP6pJvs0CS9i3rogd54p8FUYV5uGN0iO++hrtjSN
         cIk9t1aO/AIkg9L3nLGQAEXfktLBwTXOH8K3+EWkQu6N/NafOVETYF4AYYF+Cl8xQib2
         DmtEHv7vGlKZ+pRdliF81fznVCQZh5wXuC9h7SS4K+Aoqwvt6M1e509CJKzqGjFtjCzq
         WpaA==
X-Forwarded-Encrypted: i=1; AJvYcCXQdT4REyQhO6gaaBTpv2o6/6c4MwJo7AvCMLa0GZ9192eWiKAh1arRykdZAu4zDscRGFTv@lists.linux.dev
X-Gm-Message-State: AOJu0YzGq7OxF+Dv0uqbun0GMVI+rwQKpLqxFARhI8Allul5c/TOFyPF
	R7Ao4u2FmYcHS1PWvktWRoeISVvda7zeaPD7vM85BS2Df2JI2nFAnuS5yg91UXK6JwVxmnnZapz
	KctP7rlfw0osrrm5XBNnyGSSB9HIvtW4=
X-Gm-Gg: ASbGncseYoCemcb+N0FQbltRsZ9CKbwHof1utMl6PImOQTo0VWR+N3inVTNx46vl0r7
	F1bXUa3+JXdqHWg0fFch967CDRaQPitSw0XwS2RVAtgTRIkuiHjZVRVPi9TAFmkAhAejBlEBx2v
	SzPGWTEO2TqMAkznJkLsA70VSgHhJYPvOOCKzuCK3EOWzBJEFdSpX3lCN0h5s2XSOuYx7FDvz2U
	Ip75Zve
X-Google-Smtp-Source: AGHT+IHy2Ok/9ud9aEQGUDRQM+qWc2wa92UUS6hzjNcs/utKgCV7TVhWcokhr/gmQj9XGNUqz/cnLqWlv7GJ8YaagVU=
X-Received: by 2002:a05:6870:b12:b0:2e8:f5d4:6077 with SMTP id
 586e51a60fabf-306c72fea4emr6085604fac.38.1753400320329; Thu, 24 Jul 2025
 16:38:40 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CANaxB-xXgW1FEj6ydBT2=cudTbP=fX6x8S53zNkWcw1poL=L2A@mail.gmail.com>
 <20250724230052.GW2580412@ZenIV>
In-Reply-To: <20250724230052.GW2580412@ZenIV>
From: Andrei Vagin <avagin@gmail.com>
Date: Thu, 24 Jul 2025 16:38:29 -0700
X-Gm-Features: Ac12FXwyhu4hKnB-sCEEdNMiO11nDVh2Vc7kK1htFygVvQ6qXTEXTXe-sHhe_MI
Message-ID: <CANaxB-y2MYkrsik-SKsuB6XE1Oe81y1UiTt=m46Fd=7Y=ysAyA@mail.gmail.com>
Subject: Re: do_change_type(): refuse to operate on unmounted/not ours mounts
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel <linux-fsdevel@vger.kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Jul 24, 2025 at 4:00=E2=80=AFPM Al Viro <viro@zeniv.linux.org.uk> w=
rote:
>
> On Thu, Jul 24, 2025 at 01:02:48PM -0700, Andrei Vagin wrote:
> > Hi Al and Christian,
> >
> > The commit 12f147ddd6de ("do_change_type(): refuse to operate on
> > unmounted/not ours mounts") introduced an ABI backward compatibility
> > break. CRIU depends on the previous behavior, and users are now
> > reporting criu restore failures following the kernel update. This chang=
e
> > has been propagated to stable kernels. Is this check strictly required?
>
> Yes.
>
> > Would it be possible to check only if the current process has
> > CAP_SYS_ADMIN within the mount user namespace?
>
> Not enough, both in terms of permissions *and* in terms of "thou
> shalt not bugger the kernel data structures - nobody's priveleged
> enough for that".
>
> What the hell is CRIU trying to do there?

As usual, CRIU's doing some kind of ritualistic dance to restore a
container's state. In this specific scenario, it's about restoring a
mount tree across multiple mount namespaces. Fixing this
particular issue within CRIU isn't a big deal, the challenge is in
propagating this fix to all affected users. Given that the kernel change
has already been merged into stable branches, CRIU will stop
working for most users.

The criu fix is here:
https://github.com/checkpoint-restore/criu/pull/2695/commits/e91d74a27b723d=
4dd1f9aceb83601b1b8c2b50a7
