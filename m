Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796141703;
	b=PVwat40C3ktFtdYgzhV/k+G9QDqat9nzL3in91V8UeXznQpQWRdiFn2GC1/ww3/wNZoB
	 25dbUU28SXPAHoHzGRn4i0+qgQsj/7z/3QmeYKw8dgQQZXz7tGpnzJhoQH38zBAdkLC6T
	 rrREq4vhkTMGHggwGxF623rLRKLnczYHNDy2hT8RsY92DXClqznB9Rxf5jOKxgI9lJWNI
	 gF3nutazxTMuxzI3Q79gsbbJvylp5O/TAb9sjmewmjj4dLEDWM4ZalOgDj+jN0WeSPZs+
	 PPaRl4FFAI+HkXAvdKqVJEVvjMncFImpgrF4JtDeI+NoAi7RXoBOPemvCBu1h0TRSZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=17fVotGuhxZxo2f76QjyF3wpYy+U1bO7gfr3KPBz1KU=;
	b=TYULEaSjzZBKAt9/qHn2BNp6XVEtiA/fUUWZ6j16d0Thuyedxx7BW/Q9qSFuhTO4gtwj
	 Z7JwKSd/ci218VRqjj3pXp4jMovmpzvh2Hrb/h99NNjzP//N/apz6vPP9trGxmTETNd55
	 JCTsDkRL/3KXXmgboPkmWaOHXen62nq/hV6oidl87Futw138WG/nPX8gYRKmzo5kIOGb0
	 fwQXa9FjYYdCAKAcQl0gEJYYkqrHScdflD294se3AmlpdYUeRfzZ2BVgy134w38JELKT5
	 ghMC87uONokznokFsq6cNYohJS0dRM92Kh4JAWf9EBUukcAMwniWQ7Ak/lTN4uyMByA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jtZ2zCWg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A94606A330
	for <criu@lists.linux.dev>; Tue,  1 Dec 2026 16:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A94606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jtZ2zCWg
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55c7445cf85so2682581cf.1
        for <criu@lists.linux.dev>; Tue, 01 Dec 2026 08:15:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796141702; cv=none;
        d=google.com; s=arc-20260327;
        b=UKwZNkiE/MiGQHH6sxoTROeWho+W/eS22S0Q1v+0RAnlLI7DbHGWdgyeoDm8WPT90N
         6WjbFJbJbkaqbSnvFR/+nGw5u36ViWwksDiP/laYPyhiaDPwUvoRv5ss3OMqMevr5hxI
         oCs6LoGlK/a4eV/al4vADhaei8VE7t8eMF/1c4rZ1rRtjZ0vheoRr3OmbVZEY0pAGHWx
         ZTNoh3b+g9/5JZ4Ik8JfJb9RcBPkShvaGgNh7bjwkehOAyukaxwrDzla8kpEc9UsOe9u
         jXObVDnl6FUku/Vft2npTy08SjP9YBaU14FSKI4AjTUx39VAF6dhDMmXm+/G0BRDBcHd
         46iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=17fVotGuhxZxo2f76QjyF3wpYy+U1bO7gfr3KPBz1KU=;
        fh=nfocb/5IuX655rKT5TbmLIDl78MPEltzu7UEJ8dGOqE=;
        b=YOrapdkWbsnvbyyXitVazW6CniVtoyYwoDs08cAgLU9SkhgD8R+7jIIbHnr/jQBcYJ
         YKB44H43EwJtXt68d6ti35cJisbjZK7X6MvdsVui37i6vUF85pcL9yEOJfhfUD25M6Uc
         ZR1h5tuJI8EfAWz4DJR5nulMBsAlndqjq0SWfX5CfzlLQNk8h4/Nj6344n57jfUIhcMg
         dWSUwrmIs9xmjbRSTqP5TJqG6N1tVyOQoQMVxWDdYHpc0/19tKaOiBJNK+e5g3xo6Vjg
         q2FIQPNUkub/rBhJP3ytlE2Uq6Vnss9AFvqPS5LQB7qbLjUJBhS6CLlpq5eB2hPgkzJ6
         NebA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796141702; x=1796746502; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=17fVotGuhxZxo2f76QjyF3wpYy+U1bO7gfr3KPBz1KU=;
        b=jtZ2zCWgaaHHKFlyh/QaIJCaDBAsac9XLC0GkUD/Jd/3eEIIAr45M99XKE3wudm7jZ
         FNalZgtbqTXSCfwQT6acdR4y9f5LYXuKHqnGSTVJBMDTt6rBIqc7m2+riohqwnmCjliK
         Yf0M2fQEeICqmG11dUvjSzvbCoNQuMH3HRd2SdSIOVytw04z0dCINP7cOLOOUVpcaCMl
         AdXgmyvWZwkzGAoRIjXrNXpYGYdFTqf3XP9xUQgFp+N/6lBbSmzXIEaHK+/ouHJo8tCq
         cI55obCyPvmkZvo5Od3LxB7UXCwFwtNFKhFlXc33MEpj4nVnA41uslDTHmihTNaQi4zR
         ieDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141702; x=1796746502;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=17fVotGuhxZxo2f76QjyF3wpYy+U1bO7gfr3KPBz1KU=;
        b=s7YZydoByCAGfGJobsi3JNfDxox2CK8ycI0kZlZyaTErxuBxSXFeyZHktuTvolQnFg
         PQyAhkC5/Pj0qsZ5S3VU8ytvUtqH2skXqPg2ieJpMahZ6c7Vh3V5YOL8hQv6QkN/LHcF
         r66JlQHGtA6aGfl9DXOo/yZwhyqlHTRd8MIed+2Q2NCBe9gLQUMdYjfZ6dCCPdUGEhD9
         GZh3pHL/Vo+nUM/hsRBwjqiZU8nCvdWYeaq+SwZzRxGTFZ5/gmNCSRPQCWaQBAINKVYe
         hQBCU3EWhSGjvURka9so0UQ8M50/SMbpyos8D4zyg58qnx49hQDrsmJnWyGsERkv+/gb
         lkkg==
X-Forwarded-Encrypted: i=1; AL+hErFcUG4L+YbEtQhZq10hpoPuL+F4owJUhG01g0QxUK9Q4kCdGB6YWVpOP1q6K7a7qGWQTpdc@lists.linux.dev
X-Gm-Message-State: APuU4Z+WTadKjWWP6jWOCN71LeaVmT/oJ8DNNd8952EKt03jJL0xiEqF
	fl4poACZlWZbUpFHkP0NpLsHTgt4T9z7DPI8HBj/64+niBhA+OAXma4dSZOqaruLYh/H9xTPWQC
	01Q347x5YdKSgamtr0eGtdi3PJRstoD9C6z9dytNL
X-Gm-Gg: AZFdTZc4LMeKiH3zvCrWXZs8sO3eW/YtAcwY2CLeL3/HNXt3X1myFnzjrG6D45YHKIV
	l3DSBVl/TOzLCY2xgXg3/vxTIXSCqnLYeOOcg08CdS5lx2gQBq2wpUQj1X4LysDfu6I8vbmfdPR
	gFh4q05e3c/Wcu69s9bTsI+L7qPSU9lz4Gh4d2GXB2JOFQ2DRmoifYuSzp9eBjzWIfbc7xUnZPs
	g/jCbqvtHIx5ARSfD3k7CJQWbsh2CqXO1nQYCkWGJkwcY2zagzvpzZKhUwbAQWRsTflmRMpENk8
	gpqpgCaCfEUo1mL08luirdkDFF36vFMnDkH2P5q3Pr+sCbeIuLzF0L8kgYAlgR8QgtFZfffkyJf
	0ZsytEb/98wS1DhEk9q2uXCFb9pQxuoP+bVc=
X-Received: by 2002:a05:622a:1e86:b0:536:3ee4:81cd with SMTP id
 d75a77b69052e-55d88127bafmr183412961cf.4.1796141701412; Tue, 01 Dec 2026
 08:15:01 -0800 (PST)
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Post: <mailto:criu@lists.linux.dev>
List-Help: <mailto:criu+help@lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:criu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260929232621.3745312-1-avagin@google.com> <CANaxB-we88mTkgX90LEvFdBsLD+XbHChODJJKmjPp_M2_KJtSg@mail.gmail.com>
In-Reply-To: <CANaxB-we88mTkgX90LEvFdBsLD+XbHChODJJKmjPp_M2_KJtSg@mail.gmail.com>
From: Andrei Vagin <avagin@google.com>
Date: Tue, 1 Dec 2026 08:14:49 -0800
X-Gm-Features: Aa3M54qSZyLGuYHJftarrz3gtLemfPXTqSmYkEmaCJB_UcB3MaspeHiwUAg_G1o
Message-ID: <CAEWA0a4iuoSa4=qWJpRsFAKP_YWf+Hp4ake8Bpnp0yje0GTzCQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] x86/fpu: Allow restoring signal frames with larger xstate_size
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, "H. Peter Anvin" <hpa@zytor.com>, Andrei Vagin <avagin@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Oct 21, 2026 at 10:50=E2=80=AFAM Andrei Vagin <avagin@gmail.com> wr=
ote:
>
> On Tue, Sep 29, 2026 at 4:26=E2=80=AFPM Andrei Vagin <avagin@google.com> =
wrote:
> >
> > When a process is checkpointed on one machine and restored on another
> > (e.g., via CRIU during container/process migration), any signal frame o=
n
> > its stack carries the xstate layout of the source CPU.
> >
> > Commit fd14edd82077 ("x86/fpu: Pre-fault only required size of xstate
> > buffer") enabled restoring signal frames created on CPUs with a smaller
> > xstate_size than the destination host's default. However,
> > check_xstate_in_sigframe() still enforces that a signal frame's
> > xstate_size must not exceed the current task's fpstate->user_size.
> >
> > This restriction prevents migrating a process from a CPU with more
> > enabled xstate features to a CPU with fewer features, even when the
> > process has not actively used any of the unsupported features. Because
> > the actual set of active features is recorded in the XSAVE header
> > (XSTATE_BV) and validated during restoration, a larger xstate_size is
> > safe to restore as long as all active features are present in the
> > intersection of frame and task features and the buffer is large enough
> > for them.
> >
> > Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>
> > Cc: Borislav Petkov <bp@alien8.de>
> > Cc: "Chang S. Bae" <chang.seok.bae@intel.com>
>
> Chang,
>
> Could you please review this series? I remember we discussed adding two
> arch_prctl commands to get/set which FPU features are actually enabled
> for the current process. I have these patches ready and will send them
> soon.


Friendly ping on this.

Thanks,
Andrei
