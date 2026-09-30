Received: from mail-oo2-f38.google.com (mail-oo2-f38.google.com [74.125.231.166])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7107044AB86
	for <criu@lists.linux.dev>; Wed, 30 Sep 2026 19:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=74.125.231.166
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1790797082; cv=pass; b=dbfFLw0oWrGQAhW5ykEKCAHySsyD+ekcvzsvGXP79QG+1ic9gT+yiD0vxITh6gtFBjTxwTafmEQxuqDVPKsAEwJovQSCD/RXYAQ7bWKnZx0PwNwfLEV8Xu/Q7RmKk6SpCJXSrgeO2xKCU7CqcWaLc0P3W4LT6WPnInm29MuuU4g=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1790797082; c=relaxed/simple;
	bh=PVSaTCIbvuvldSa3Gy7QhKra3/fS4FKyKxTvIAiixZM=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=ryc3TYMKJj5UP/vwb3QhTZiFQ4QqDSbDh56W3ON7f6ak+7nSFfwSGIgJEAvqojFdNNV4kj0dgN3dJWIRfKEZWhTG0EHIzoTZqiGfnqkxtb7wBzEfOXwrriPYXYJr54f4+tYzlkDfxcAdJYPPp8NOCWlQs2jbWXR+NCKVSH+TVS8=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=nAmflCuI; arc=pass smtp.client-ip=74.125.231.166
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="nAmflCuI"
Received: by mail-oo2-f38.google.com with SMTP id 46e09a7af769-81bea216172so2604509a34.0
        for <criu@lists.linux.dev>; Wed, 30 Sep 2026 12:38:00 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1790797079; cv=none;
        d=google.com; s=arc-20260327;
        b=mA12bFJI6cJX/Neganxt1s13RRpKw+lEv4UZKGYfI+T4pD8jMY26b0SXN6Y/BZ9FJB
         sAEHuxryVxAMonRZDPFPMOwQX0vuB0riZoq1c+NR4+jfWG603Hkg/2tEn01UZSUxLmnd
         bCBaNDpJQUo5rVoie/+em64Jb7zL1V4K42cf2GOVUcWHk8nmFSgNvVRoDvISSf5SR7Kl
         VCJ6yx/SyXocooo1BXe2FiEpo0gyN+03/Qpl2R2NW7zPGeS8RzkSkRKsfe+C3enPpKAd
         NQzJksodUUb5D5Uf5YMM5ctPNsYzYx3fkeg0sjqc3mfM7HLeh+1pLQ6Y5W8269RCGp1b
         aeTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PVSaTCIbvuvldSa3Gy7QhKra3/fS4FKyKxTvIAiixZM=;
        fh=hn3saVay9cuxMBtGlybTAm3RIykoRY4YC364uFI/zVw=;
        b=hJf0COyXXQAPxGh968RyjzjjZlN3tT8xzrj9plGfLYHrKZl5r2Py3jVpxkon7J76OZ
         vPcq8xIPeToD7uFcjUDWUGlvLpTCBy6OCx7BKZWn/275HYDH7Y5TZ3DTb5E2znSL6dKE
         0tLkXbO4+bcLCmACfOSNq8W+R1KksxsCO0KmmSfE7hJr42grMr5hNbV3XSaT+Mlphfoc
         LyMaxVfemVjs/BiR7dRrY/8nh2/ecZZ80DBVP8lrIdPpKUJe1Rxf5Afdo/D74R3Ek4ww
         2CdqJa1JKnAXlPxJmp6o6pTdNmE7Aas3PmCIHcu0d9Uqf2dJo8Vs5i06jjPfuDEk2mtZ
         pnjg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1790797079; x=1791401879; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PVSaTCIbvuvldSa3Gy7QhKra3/fS4FKyKxTvIAiixZM=;
        b=nAmflCuIXxplsoLmGlgm+BDhd3s4FbyqyWv29dleir5zaaEPfrOhz740qRw2RB8Ymm
         OmNgP+5iMcR7VhPg5AhLGz+ffVMcGfDT5E6SmYBsL3VYvwTPqOj1sQ0z4oKCGUeMENMZ
         SqgqXq+aDTS6XNaQ0JYLmGTWt4aNYF2mwFKLoMWzogbQ122Br2lzRhhKXn0oQq64EJmu
         w5O4OinFR3vNs1iaZziJf6yUHBCkSQeb0zK6ZbzdQm2AqHRUyM99ZxfKu+rgVNRC1R7X
         lITM2OMCudTJCAmePKAERDlNr+2T66fEb+ubpkAKX50p+X5d4NBG72ST33BzcJTLdvlA
         YQiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1790797079; x=1791401879;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PVSaTCIbvuvldSa3Gy7QhKra3/fS4FKyKxTvIAiixZM=;
        b=mofu3VBCPNY8iR7cTj2auXsSTI5lsz4ku5knjS/piJNAiaofjpQSVP8u4uqDjdjjih
         zKq2zfo8zlvbtH1id2WRMuMJ99TI9NCioMfWB2OcI1qopaZsTyaIg64w6Sc7nhdgQPgg
         JrVv8pkcOcbOrusP7rNAyBQmO7WOoVHnWEfw3Ep6lI5/7bLFTPJzoh8xyDRftiB+xF5q
         bt0J1mmV5CWP0VdTGWkFePc4oIFBEz8btw0SdTk96AGQWr9ujAwIslJR1j0NIk63Q70j
         I/GgI8eLE6fXYQHRdTSnaIvp6D28tS18rKHIb8Svet/q+QVNsJO/JDyUtReZamLd+4ww
         XnFA==
X-Forwarded-Encrypted: i=1; AKwUvBzdhTxI0rf+PA/vnQeVptVJ5fV3Sgk3V8Q/xf1MY+Tzh3LWP2Vp1lB2KhIFbOO7FLX2aOjx@lists.linux.dev
X-Gm-Message-State: AFuF++kGlsF2K17Nhnvba/xq8XzeGYcMRv1X9n8/xZ734qKH2QYOCd6n
	EbkZazQWrBXTfamnS+9IZiwqs+xwSWUtamJakTtrdDxrPgDqsfGOZaLPubmSZ+dS66JginzmJXT
	8rC5oQeq0MaUO6J/b0D082hVArHoO3sQ=
X-Gm-Gg: AYBFou2rLxBZDOXEXobArOli/g+X734xB5uPsusbRC6rbtDmF8tWqHjqJtfNEvLdZz+
	TyjkimWT+chXaEKgfkjjwsWWbbaxgI89knDgEhk9KdcIMQkAvEix/9DDH+Aq5M/lU5UfG2OgDAx
	1ntxwGi2pP2C+y2ufoBiVO0C1kAK4BvClIBMx8b3ml/rm8qJZXgyQnxlHTQJrur6mXdf4+sFx48
	eZTkWYGHrxK3jiUo3iuAPhuOY3Z5w02XmW9CvPDRh+5qjI1qQmtqzayyUFDVFEzS/019DYblMeS
	TWZaFBeMZmYBb9CD/LRqER9YeTWmOC8hUBWpDvS7bMq0KquOfTyrOQ==
X-Received: by 2002:a05:6830:83a2:b0:81f:707d:7646 with SMTP id
 46e09a7af769-8204980c727mr3188073a34.14.1790797079277; Wed, 30 Sep 2026
 12:37:59 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260929232621.3745312-1-avagin@google.com> <20260929235700.GBarxQTLOrWy1I3UZr@fat_crate.local>
 <CAEWA0a6McVMNv1ALC7EoEeA9-7_7u_b5JrsqixifvsfVJ7b_8g@mail.gmail.com> <20260930025153.GCarx5SUn-XMHNdly1@fat_crate.local>
In-Reply-To: <20260930025153.GCarx5SUn-XMHNdly1@fat_crate.local>
From: Andrei Vagin <avagin@gmail.com>
Date: Wed, 30 Sep 2026 12:37:46 -0700
X-Gm-Features: AclHuK9qCi1FrPZuNiOETWOmGmo5wY5-dsXzDO3i3GDoGQmMl29wtmB2ggOwhd4
Message-ID: <CANaxB-xYziLhUBXreHKf6FRvyvnRnHy5iWu5yKwEAATPoEbQLg@mail.gmail.com>
Subject: Re: [PATCH 0/2] x86/fpu: Allow restoring signal frames with larger xstate_size
To: Borislav Petkov <bp@alien8.de>
Cc: Andrei Vagin <avagin@google.com>, "Chang S. Bae" <chang.seok.bae@intel.com>, 
	linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, "H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Sep 29, 2026 at 7:56=E2=80=AFPM Borislav Petkov <bp@alien8.de> wrot=
e:
>
> On Tue, Sep 29, 2026 at 05:02:50PM -0700, Andrei Vagin wrote:
> > I think it is a misunderstanding. This series is actually the next step=
.
> > The first series enabled migrating workloads from older CPUs to newer
> > ones. This series enables migrating workloads from newer CPUs to older
> > ones.
>
> Aha. Any particular reason you're sending this separately, after the prev=
ious
> set?

Originally, I sent all these patches in one series. Then, Chang
suggested splitting them into two parts. The first series was mostly
straightforward; it contained documentation updates, code refactoring,
test updates, and bug fixes without any user-visible behavior changes.

The second series introduces a user-visible behavior change and requires
more careful review.

Thanks,
Andrei
