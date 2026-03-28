Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B411BD9D0
	for <criu@lists.linux.dev>; Sat, 28 Mar 2026 00:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.50
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1774658001; cv=pass; b=e8yQv2u8l3j4yP61Yfi6nTRrvlvw/MI2Qo1L7CL3Z1uGu/oCHSYqdu3yE9tMRKTF+K+Awl8ahnRSgRk9cEGHkdsRx2+6zwi38RLXBrzQz1uPSZ+qDyeGyIHfclUdvx7d3gVFYF1xjU8f0N4QCCtcfHQ01ArIgOVl/fsfgRbXMkU=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1774658001; c=relaxed/simple;
	bh=mygboX3ndAZ1fZw4mhLU6ioHX9FUG1Pv9amtp9T+qwQ=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=pprAyJdnYED5iyzL3AZRyKEoczdo7UXk9BK5SmsH/Cek0P6TZciJob7qxnSLvfvBLUzkYhzF4SiWbOgIzQRWfDNTdt3qayBC0bH2cyK2bv4i6EfePjSEL/VwpbLaSZWQdSN00AdKyEXjiKW2Vlvqgy/Jy79UXNTBU7tFMgXuI4A=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=abPErP0b; arc=pass smtp.client-ip=209.85.160.50
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="abPErP0b"
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-415e568a7ecso1067342fac.0
        for <criu@lists.linux.dev>; Fri, 27 Mar 2026 17:33:19 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1774657999; cv=none;
        d=google.com; s=arc-20240605;
        b=fWJEcjqJXrQ6GU/imM8EMriLs2SIkJPVDOnMOJLIwuUrOAZIewKQg527038NbwsPFk
         FXS0b55oY5h11Cqh4Rl6qXvWVAx8fyylWK1ZuEWHzbzv94uWyWkcS+I75YfDB9b1C/y6
         PDtJd8WXCHpgCh+X+2N0AUnLHs/PxaBLRi6W9LqGeQWPhOlgEUs8gT0ol52CFBHbkIwB
         RdBA92XOyqUQ8J0yWvlNeoU+s2mPHCtFuldIa9vlotMduI6+Qj7xynkeC55cW96d1PEI
         /N+jxTNrnJ+SnzFErZeOz4ZSixNcWdTRC4u+HDTG5bcXUjBkAIPj8rRBSnomKAZ7MlgK
         odvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mygboX3ndAZ1fZw4mhLU6ioHX9FUG1Pv9amtp9T+qwQ=;
        fh=bB4CNqPS/HABMjJkdwJqaZ39MeJB84NEe06pPrG6LEU=;
        b=Pc60QTlTFV7ew5HbpMdyJytEiYTBeQYRx1N1peTZAQziQTqXSUf8F+NhdBg/hJ904V
         9PJrLyPznX+rnu7iHsPO0x1odTYmrSTlFo1MjINrkN7ulJkz5oFMyOoCc2SXLWuAk5wE
         IxmB3ZV4rlhRebD5hvdHVjr/xVGsWw+9i85uHzNXybnck/cZqzTrjZwDuAiclR4xfpyo
         c/6tq6V2gfm0nu3BxE/T8wR7G13BYrt2mqmOIeGxtY90WF+XnNb6IJb/Hb/06LkacgGZ
         UWYJZR2ve5nu9KKlescTLNOONKS9/RcHMrYHhZ1lY/T+9xr9PMvI3HN1+vs2gavqDwJv
         ulBQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1774657999; x=1775262799; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=mygboX3ndAZ1fZw4mhLU6ioHX9FUG1Pv9amtp9T+qwQ=;
        b=abPErP0bBE4TxK+bUwMr/5cSoayCrxkzzQWOdrOsYMWs00IWYFyjT7lEkRTnNfe564
         xTeeMeZmrdzQgJv8K8w2sL89mwaJ5JiGpXgm42a0CCvi41Cnt+8MFlqHADFEzT0c9oW7
         BMGoHe4sosP9IgjyLgSbHUkD7HDtW4ME69OppR+m1YR0Rf2vbh4R3PCw8Hw5i2OmD17t
         nTZiWs5jeizQxuuokb2Fnrobo7Ostm8IHICaGnQRShtErnsFJ8d2FDfqYodiwaKpmyCU
         9s46dwbLd8Alvl+1DhsMrFrvVngTBq5XJaShKcTHtvX+DilS6dp4bThlSi3TzuEW9hXx
         73eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1774657999; x=1775262799;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=mygboX3ndAZ1fZw4mhLU6ioHX9FUG1Pv9amtp9T+qwQ=;
        b=a/vGrq36RZbA3o0WxcF8A6H00aMnTulhXfahGXtbN50uYNVuy5TETz0UK0kdC0DAGi
         1rPTr471txolWNP9bnvkNfwtRSC3sdC71BPe6D5vw6whhbD7c79xLaYmNFaxHF1ojt5b
         5XD+BTLWFQuciYhmYMD0yKrc5Lti2PFGA2Y2N2eJGNBmV7qw1k21bUw2Plq1FyhTGJWb
         CUoRuFo5sF3slbNKcvqJQFgGFKWMaSfwc4hSO4XOIFdJ/bT58bxSx6z/iiaoYzii5Tc6
         /0KjPrTalw34z3BbGrWax13eS0KGo1yCflM2fYmCRTMF+WLy9k4crt4mcYIE+2fprNUc
         NnWg==
X-Gm-Message-State: AOJu0YzNuQ+NVG1yI5V3RU0dAfmyxYZxkQKrRot5ZYniHPlYBbXWc9S9
	Qwe4IIvQMjwTmjNOXE4UsZFvlzkjAhkZbVNOfntKbJ4wGHXpBTLTGwDtc9TY32R2FGv6r7LA1qy
	lR5lfOT+EbUyEnPfHa6vTS7XRR7RB6X0=
X-Gm-Gg: ATEYQzz9nkiwZwAbpeyWXfvywSUzm3ZgApV8l13OmbOGXLQRh/A95fbjk1DFrXhZg3S
	/w3/mIbeCdL5avddhxniPOh6vhRch8Vm6sO8rBWyClJWWzkfEDwg/O+u7bCMln4/Ie3nTSYJubw
	qfwg17ku5bC8EJgICH+6+DcY9cUWVqAnWP9Qc5X7vsGOfIQRKVJHkAFY/+/JAGrS/ZCXWxA4b+l
	3Jiyzcq5XUJ7sheH2gFzKGNqZXpLT84dRYTMhkbB/811fdfsquxEukJDgT79n0dxd/IAV/8tnW1
	r+Jy0wE7Bom8jhCNZA==
X-Received: by 2002:a05:6871:7810:b0:41c:9c4a:151b with SMTP id
 586e51a60fabf-41cec26dd4amr2197270fac.23.1774657998926; Fri, 27 Mar 2026
 17:33:18 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CAL72FQpQiQBwTdFe8C2yrJatf6vCJ=Wr-yvhxiA4B5mGcWCYOA@mail.gmail.com>
In-Reply-To: <CAL72FQpQiQBwTdFe8C2yrJatf6vCJ=Wr-yvhxiA4B5mGcWCYOA@mail.gmail.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Fri, 27 Mar 2026 17:33:07 -0700
X-Gm-Features: AQROBzDXCDO4zjtt6xmXNNPz_AeCBpp9HVp_-AbXLfOnXThMmjCD13H_dgruoZE
Message-ID: <CANaxB-wLnYoh3N=Cqy_NpLNEjxW4AoHJmkZ-13XbhEhV0YgX1A@mail.gmail.com>
Subject: Re: [GSOC 2026] Request for feedback of proposal
To: Shresth Maheshwari <maheshwarishresth@gmail.com>
Cc: criu@lists.linux.dev, alexander@mihalicyn.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shresth,

Thank you for reaching out. To ensure equal starting conditions for
all applicants, we do not provide individual feedback prior to the
start of the program. Additionally, due to the high volume of
interest, we are unable to consult with every applicant during the
admissions phase.

We encourage you to put your best effort into your application. If you
are accepted, our team will be fully dedicated to working with you and
providing the support needed to complete the program successfully.

Best of luck with your submission!

On Fri, Mar 27, 2026 at 5:29=E2=80=AFPM Shresth Maheshwari
<maheshwarishresth@gmail.com> wrote:
>
> Hello CRIU team,
>
> I hope you are doing well.
>
> My name is Shresth Maheshwari, and I am a third-year Electronics and
> Communication Engineering student at NIT Hamirpur. Over the past few
> months, I have been studying the CRIU codebase and building my
> understanding of Linux internals in preparation for contributing to
> the project and submitting a proposal for Google Summer of Code.
>
> I am writing to share my draft proposal titled =E2=80=9COptimize Copy-on-=
Write
> Memory Dumping in CRIU=E2=80=9D and to kindly request feedback from the
> community. During my preparation, I have focused on understanding the
> dump and restore workflow, exploring memory management concepts such
> as Copy-on-Write, and performing small practical experiments to better
> understand the behavior of memory pages.
>
> I have also been documenting my learning process and hands-on
> experiments while studying the relevant subsystems. My goal with this
> proposal is to improve the efficiency of handling Copy-on-Write pages
> during the dump process while maintaining correctness and reliability.
>
> I would greatly appreciate any feedback or suggestions regarding:
>
> The technical feasibility of the approach
> Areas where my understanding may be incomplete
> Potential edge cases or considerations I should address
> Improvements to the implementation plan or timeline
>
> Your guidance would be extremely valuable in refining the proposal
> before submission.
>
> Thank you very much for your time and for maintaining such an
> impactful project. I look forward to learning from your feedback and
> continuing to contribute to CRIU.
>
> Best regards,
> Shresth Maheshwari
> NIT Hamirpur
> GitHub: https://github.com/shresth2405
