Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CE1477987
	for <criu@lists.linux.dev>; Thu,  7 May 2026 17:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.215.175
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1778175588; cv=pass; b=Ww+Cz5asTop0o/XVj42neGXxAyNpwOR+10ZV5iEKD33AFL0u5xsJYVU05+xrsFGTX+2nbs404C7z/xdnMXiWMeQyPXsW8fl2DvphclgdcRy8sxB7ejFXetTbYY0tTnWIEXISfNOTlbDs4b3xHbB2iHuVOxAhSFAgT2dnhiq1Bvc=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1778175588; c=relaxed/simple;
	bh=ohsR/fIMQJjHroY/YB5ZaOasovAVfheXp/CsvW/39HQ=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=fkMYh4grt+zikyfLB5oqVutXt5iKvVGVAh3JsfKvzzyW6X+wHQVLvkAEPYxskfrGs90CQQRlQoWIeG9YrW7HBctSLS0S/SbvkSxObuLQWekcMPwDnyteRQoUx9XdTfrFrSZZvcOwj5cWVQarJDadGLK0bBuJ2uLjiJGk+gsdnbQ=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=T+30Vf+l; arc=pass smtp.client-ip=209.85.215.175
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="T+30Vf+l"
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-c801b30188dso495944a12.3
        for <criu@lists.linux.dev>; Thu, 07 May 2026 10:39:46 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1778175586; cv=none;
        d=google.com; s=arc-20240605;
        b=WD4mvxLJXYzjLDZ7FpUgL99b7rYGA4UJp7lHEO4N4IvuMXBEFXXd7iuaM+t3/Z0nnH
         zjrwq05eexnWdhSOmUzPN/QTXgysv74iNGaRhCzdmGGzzIRWaKcd0xITOJxB73oBohHA
         qs1xfQbdTd+L39yxhc1los70po/itwcvmmIY3Grwo/QE3EohH+ShlULbLvJ54j1WsUBA
         7Fx6AxgzKWkMqAUhurRwdb915pLNhrfzNhhOn0Wx1C8SUvxeMr9i2rb/l/x4xgvnxwKb
         ky2mKwYm/0uQYGOBMutoOtJbWdM4OyOSQXkQHJH7m/UfmrPrAl5QNt8m00fd9ZrZBbTg
         LBlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f8+wFt4NqJIqcJNAHfqYFfrJjs6Ue3R50oWtEk7OHbw=;
        fh=zaRRMr+bPD5Rjc9ZJEOC0sKAbFuPY9vFPu+CEHQ70NA=;
        b=C8lwZ5xqt8sN0QXbly2ZxALzYAovJEreynTF32AkSIGmW+tPVN/+uo4B+D7wK782wY
         IVxtUz0z2I1VrOTaSHkx9HcE4y4B6if4zJ+yMN+Si5F+eEg3Ya76ZQuUwt4RspF3ncur
         cDDT0mp7W/bGs6A1wYLo4CLej9VfQLTcU7zzsynC3dAhBwYHuE7U4o+rM5Bde1fuhAxv
         Yks/KR74M4ZP2M7fPffqxUZbgmncxO06LfuA6HJzlIeKLzUoYNvbGmKPiECyTMLMh71Y
         1bZQfXZliYAHVY6GM04PNePVL1XGGnJLzxhlo3Fg8CdEyXTf8oOfS/hnCSlzrBzm1wTh
         2Xrw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1778175586; x=1778780386; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=f8+wFt4NqJIqcJNAHfqYFfrJjs6Ue3R50oWtEk7OHbw=;
        b=T+30Vf+lc8Wajnw4rN+8fWWbTpuoBpkvQx3rKPU7olwkVyvbT6shAg1VaXD+Q6Jrd4
         ekRmWUPH2ANL8DH0cbbxPv4ZttHKSwOFyEuHMRomcQkQN+9yFsJ3BWSV5ycFTzUoArpT
         ClaLVPi3Jyb3DpG7yBDWncgIOqBjN1MgcEZXXRO0nFtG5G9XOUdfrpKT3xVuu8+HAOp8
         k+xa8JCQAs4FL9hm3Ylx6wRKGMdNfKkIZSBSvcsNdQ2TPwXBTNbvLmoTtIOZhkBy20bf
         Rxb0/hbogz31BYn6PNCE85tCmpDC/motAjjh2A/KBag8PBAq5UcaFwsDdXB1tvD+mZdh
         OoLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1778175586; x=1778780386;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=f8+wFt4NqJIqcJNAHfqYFfrJjs6Ue3R50oWtEk7OHbw=;
        b=k4YkJZp3wiJkQCODHVqGXqSIdhMOEBtgm00GX1f6wUlxkJvxTn4+fJqA903uC29xck
         rF60Y8U90iyVjgXajOMtH4EEeFliH1LBsiuRAy2ihLRjmyftq91Sy6IT/Kd/sqMERSHU
         Y3zkUIU3xH8l4GfZFwHfUnXL1hB0tnwDTaXL6Y5664oWD81fYNUgNsn+ypaupsb57uq6
         GMeMXOWtgbfetWngP39E1j7xVhB4803OMrPDoKyBml2bC5sBresr8kyajXCeDDi09REW
         hE3TXYgmw3Ht5wv1VgJ0qWfVx96YN4+PglvjAiOhlVTh0/kEKNmrfyao2H7Y51V3zlGe
         q8Xw==
X-Forwarded-Encrypted: i=1; AFNElJ9WxDQLVvmYk4X35LrMIzDGsoXPesfBg8yqdbFOrvbc0SNatI83JEuOTUG9bEaZqy32P8Bm@lists.linux.dev
X-Gm-Message-State: AOJu0YzVHWd1KGI8GN3MO/jrZ3DKeDy+/9ibGMlhsIaQTfywNtLl4pCZ
	cGx1/2KGT0aCxW2cjHCqvnEpeiimbryeF1tNAEfz9yhQ78Ap79ntHWRWAsoiQbqYYW4R9s5Mo08
	lk2pQGlTO4Y5p3wh1dP1kJZgsHin3Oe8=
X-Gm-Gg: AeBDietCnw8FOD0conEOKm8tYkxxx0VzHvXt/Kyhv6ksyWUKCe2I9DlaNsSGhkFEtuF
	uwXY5/YQwczODOGO1+s91JdYYiWzE23nGCLM4SYu0CfCg2wsdFGRnH+4s6r7eV+Fr8W099Pi4hi
	EIEcb57fjlX4i4O1g+kBAteaeyx0H3gw/EbENj5oLJWb0WxoF2OdrkizkycrHc870YbxJau0yy0
	/EvElTFsTFAky/msm6SXcRSC8IsSDm1MmttINCCctzodHhUsfYwJwAYk+roUf8rCRtBNOvecH0C
	NEujE6w=
X-Received: by 2002:a17:903:390f:b0:2b0:5ae9:ee4 with SMTP id
 d9443c01a7336-2ba79285966mr87114295ad.5.1778175585662; Thu, 07 May 2026
 10:39:45 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260429000623.3356606-1-avagin@google.com> <7c2681ee-a53c-402c-8947-e7a74f8720c8@intel.com>
 <CAEWA0a5zwHKP51V90A3J960e3o3pdVkSUMYwRJaxiD-fkP-JcQ@mail.gmail.com>
 <02a4adb3-8829-4681-b170-e3a2f44bf11c@intel.com> <CAEWA0a5=S+C2pdViHPWykvG0Dj4hbuKFVhSnEzpPWoyOh4oAnQ@mail.gmail.com>
 <c4fab3dc-1627-4775-986e-6b3ea52e7c36@intel.com> <CAEWA0a6nhZ1nXCLeiCdnKi5SjUHiP9w0jO5wuTwVoPO_JYd9hg@mail.gmail.com>
 <562f5687-3648-4912-b230-233d0c23bd70@intel.com>
In-Reply-To: <562f5687-3648-4912-b230-233d0c23bd70@intel.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Thu, 7 May 2026 10:39:33 -0700
X-Gm-Features: AVHnY4JmoJoUt9M68Dh1jAiHFBnha452Qs68dTp5pqC0x3BIE8IC9Ne_TuzXnGE
Message-ID: <CANaxB-xrHqh9zcTf3Xp+M_JX5+TVuC6e31nHMfvN1amN6GoxVA@mail.gmail.com>
Subject: Re: [PATCH] Revert "x86/fpu: Refine and simplify the magic number
 check during signal return"
To: "Chang S. Bae" <chang.seok.bae@intel.com>, Ingo Molnar <mingo@redhat.com>
Cc: Andrei Vagin <avagin@google.com>, Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, x86@kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, May 2, 2026 at 12:23=E2=80=AFPM Chang S. Bae <chang.seok.bae@intel.=
com> wrote:
>
> On 5/1/2026 2:42 PM, Andrei Vagin wrote:
> >
> > My point is that the reverted change broke a significant, real-life use
> > case that the hardware was explicitly designed to support.
> >
> > It is the responsibility of C/R tooling to ensure the migration target
> > is compatible with the source. Enforcing a magic check based on a fixed
> > offset does not provide additional security. The kernel must be prepare=
d
> > to handle "trash" data in the userspace xsave area and manage any
> > exceptions triggered by the xrstor instruction.
>
> It looks like this behavior has been in place since c37b5efea43f ("x86,
> xsave: save/restore the extended state context in sigframe"). With the
> sanity check, userspace can modify the sw_fx->xfeature_size and the
> sw_fx->xfeatures (independently).

I will take a look at this. Thanks.

>
>
> But, it seems there is no consistency check between the two. For
> example, the size only could be set to an arbitrary value within the
> valid range, without matching xfeatures.
>
> If userspace sets an inconsistent size vs. xfeatures, maybe zeroing out
> the garbage could be an option which I expect still compatible with the
> portability model.
>
> It's still not entirely clear to me whether your claimed portability was
> considered in the original sigframe design. If so, this should be
> documented more clearly (e.g., in headers and/or Documentation), along
> with relevant selftests. I=E2=80=99d to follow up on that.

I will address this in a separate series.

>
>
> That said, yes, this area ultimately falls under the rule of not
> breaking userspace. So,
>
>    Acked-by: Chang S. Bae chang.seok.bae@intel.com

Thank you, Chang. Ingo, could you take this patch?

ps Sorry for the previous html reply with the same content.

Thanks,
Andrei
