Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5E6430CC8
	for <criu@lists.linux.dev>; Tue,  4 Aug 2026 20:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.167.181
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1785875433; cv=pass; b=J4t1/Q7Cgi04KvMxLNrcsgsb74dAFIcYz7P6US+XuCgjS9mWRwxG0zOJSvgOyzk/3SJ5qKKk+m+dj6CWLitUznlxXl3aguTHQUT8pnh2k9Bvilaaju7H04rxcTYGFo/qa+PNAS4z3P8Cnfz+slddscSxezhWF/hVS9uxDXh7+uk=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1785875433; c=relaxed/simple;
	bh=0KcwUJvtm6YV8rKf4g0Kw0o5i1F1Q3V72Nr4BI5LMsY=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=ICAHw5KbwfOvSkljlrkIa3pI/5JDEb5Fz8uUeoZBXRAM8zcMLJKgQwXSTavPQ+J3mRk1ZUx2liPlKfYW3NTB/PquQourFaGsEDqWU4pFs5ssWfDVLcxOl9183rjVlKLgCLgL9gQzbelKjCrQekJ7DtcQsRUJxakK3QuXlPcuzPw=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=m+eDKjFg; arc=pass smtp.client-ip=209.85.167.181
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="m+eDKjFg"
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so191004b6e.0
        for <criu@lists.linux.dev>; Tue, 04 Aug 2026 13:30:31 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1785875430; cv=none;
        d=google.com; s=arc-20260327;
        b=EyYoOcXOqbyldjokpa//2RCVI6KA0dhq3bO3hfXPIy7Iazw2sE0oZV7cqECpGX2cAt
         1ZVkItpNeJUyBkNsLl47nc/MX+kvA3GHDBPjmZV3uU3tMbQeENSDpNjtzXsrn57v+hOM
         2Yh5bsxreRN3t4e40yUZZPRoQOsE13KsCfcWqnFpOIEENuWWARx5tRs4FTTsTCLouZGv
         8JRBVZAMJJD20lj8J0wHY5ngI4fL5TGqCOWMe9wXSyp9fWiTA75qGBU2aUkOmMAFogKi
         7sSzcF+eriU4fe6c0UVqJ9E1XV6LNVvlq011hwrw3qrgNlSuZ+jCKlrjtEUUFf1ERn39
         NzEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=95lFPG029abKxUALmlgIiAduf3dpKeoTrilthYGidBU=;
        fh=n59SaaaE+YDyGZR2aq4plEMXh4Kdo+5mdMLtWoJ7CcU=;
        b=kZML4IW05wINqMf7XXFFdCbrFVWAphVTUJJki2t0PLm3Jcz6ePaABFgQMWLYYxwKFI
         Lh00xxoUame03GUdW5aZSBxyzut/wxjUgGb7Q7j3u4EQHLoPlN0nuvb1q86XV3uf42Oy
         HXEXxB1p8+32MpUMA1oFIbZ3Wdn+ltaAa7qrgOZ9EROG0AEs8T/xR397q92597q0h3z2
         sAAzTWV5wMdma0g10m2PlU74/gTdQFP6rQjWrIEDFkzgihzJpa68eJZztSINmbkfyn6c
         5rH3k/67y1tue+WUuWLlkq/XmRbKkZ5av8QEHjBPdRL4gprCRbw54YXKnf2Jy2ebK5QJ
         L+Nw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1785875430; x=1786480230; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=95lFPG029abKxUALmlgIiAduf3dpKeoTrilthYGidBU=;
        b=m+eDKjFgz5ophWZfVya+TWaZ/gyDN987Nesda8zykekxjsrpLQWlqpgY2mH7hBNe2A
         hy+GZTB/BYpUjRbUaWNsJD75qxDjsAuSdVn9LmUef0QbXOGXu7x90d6LwbXh1ay2fzzd
         Te4xOOOp0FO00SHW05C5RGmKs6bhatnoH8PuFGYyKZAbJmpWKp8BdDT/Hbjfn1yJycsF
         UTwvPwNbzflJbUBwwcJIGMSyswOFCZqC/I/5W1LO8EowiHVmcGMFikEd8QnnOh9iD2mW
         5sGuGxjroPT07W2NgMUud9nEYyUDezsAaIG+d93xKp9CecZdtrKBE4+lRdlo+riGesKl
         gH2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1785875430; x=1786480230;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=95lFPG029abKxUALmlgIiAduf3dpKeoTrilthYGidBU=;
        b=Ro+A+auB0l1ym8aLnR2mkYvsxOy5W7RD4Ff0BHgvidOGT8PbP0NHx8U48Hw++vyXbn
         tj15KtB3Jy5j5K4wEwlh7wY/6D9vAlWwpEh68kc9YXXcxvLhMEA5JUvGtnpRd+FYx2in
         9tlJLKl4N14iGBFyiWJzWI2hBGjJ9rDKhJFdUloqXdOSka+KYk6rVq9RX35x7AVE9cpl
         QihNCevy57vSfSOCenFvjYe5elIutTilW7KC6Kn5c0j4vyLmJlHCRJ+xxKmfljXr0mz4
         eDvWF6n0xUD0mO2uFblKxDJjUvvSZPZyCLqngBmK5K6OHIK6cQFpTEEaJP9u6wqBycJr
         fStw==
X-Forwarded-Encrypted: i=1; AHgh+RpS5EZfZJh9y6g0CfkW46DccfB5dYLrwsjXwvnjjA8Irj9dV2EV34cHMOtdsrlQntxqqoXM@lists.linux.dev
X-Gm-Message-State: AOJu0YxebxrGvz+RE48SDSSrcs2+kKVKXx0XLMUKOCUwWnPqPP4MIhqf
	TupjRQzkeYgn8+A7XFOErpXQx9u5QAh9aU5LV6mnIIkTCQ31WaW6QQrc/w2CKigCoHFXGKloljO
	Q//LVOG0F5Xkt97VbsNLsFH23MhHcOUk=
X-Gm-Gg: AR+sD13w0sRWOhP/fa5DhngwZRqo1Cv4olWkvpWVVzglFV0iUoKoUzDS2zcPJX9jvhf
	o7K742jdmkVvEItaCueZE17hf/WPpHXyGLqlzi2v9j932sE7GHhZSUCmVn1e2I6S/skqroBL/pX
	0MJ5C6FmSPLu/B0Yx8magreTX2vWU5nwoKGt4JP7Jivr3DNs+AMUwT3CH+VvO4CYWbxvWhCC8VS
	CdUI4QELoOpusKTyCGkGCkRk48IgzY113CZOPUE4zUiHlJlBqK/5GPdQTZ7/xZBC7PJA/zc78Y2
	hI13IwH30duXDwm/ONZlXM9heEL/NY3tPRtgNRmbv1U=
X-Received: by 2002:a05:6808:50a7:b0:495:f79d:8bd5 with SMTP id
 5614622812f47-4afae09f3d9mr709116b6e.12.1785875429662; Tue, 04 Aug 2026
 13:30:29 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-10-avagin@google.com>
 <a4cd65c6-da2f-4ea8-96d0-993abde004e5@intel.com> <CAEWA0a47n5VUKsMTOOuXMwOZgPDMAt+1kBzbHLELAaK7oc8OkQ@mail.gmail.com>
 <358834b6-86da-4f7f-b2b8-cda31663682d@intel.com> <CAEWA0a7_5++M+aqpnzxK0PkiiaS=hT1cCBrEKYhFMydzxFC3yw@mail.gmail.com>
 <b3ecd9ab-fc00-4e6e-94b3-9f7c351edc97@intel.com> <CANaxB-xp9wfpmueemd4vz13h0E7yWHNCzYtNG5=W00oycbuGVw@mail.gmail.com>
 <CANaxB-w3m4jps=SWH8Nw19nFRSnvAhuiN=FtpebYJcULB7NXUg@mail.gmail.com> <1bc74033-ba54-49e1-b548-6742deedf1bf@intel.com>
In-Reply-To: <1bc74033-ba54-49e1-b548-6742deedf1bf@intel.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Tue, 4 Aug 2026 13:30:17 -0700
X-Gm-Features: AUfX_mwBFEIImRVO_0Cl2Cod2caYdYs9K1I58UscgsgpVd3bs2ZInLcN3DGK-G8
Message-ID: <CANaxB-yGA+vy5TiKqAOfN82EeXEcgMWrKrYGx-A6Tw-hJ_GEpg@mail.gmail.com>
Subject: Re: [PATCH 09/10] x86/fpu: Allow restoring signal frames with larger xstate_size
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Andrei Vagin <avagin@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jul 31, 2026 at 5:49=E2=80=AFPM Chang S. Bae <chang.seok.bae@intel.=
com> wrote:
>
> On 7/30/2026 2:26 PM, Andrei Vagin wrote:
> > On Tue, Jul 21, 2026 at 5:35=E2=80=AFPM Andrei Vagin <avagin@gmail.com>=
 wrote:
> >>   On Thu, Jul 9, 2026 at 2:15=E2=80=AFPM Chang S. Bae <chang.seok.bae@=
intel.com> wrote:
> >>> On 7/7/2026 1:27 PM, Andrei Vagin wrote:
> >>>>
> >>>> Dynamic XSTATE components (like Intel AMX) require a process to
> >>>> explicitly request permission via arch_prctl(ARCH_REQ_XCOMP_PERM, ..=
.).
> >>>> During the checkpoint, CRIU detects which dynamic features have been
> >>>> enabled for each thread and saves this configuration as part of the
> >>>> process image. During the restore, CRIU invokes arch_prctl() on thre=
ads
> >>>> to request the identical dynamic XSTATE permissions. If the target
> >>>> machine doesn't support a specific dynamic state, the restore will f=
ail.
> >>>
> >>> The permission request itself does not expand a task's fpstate -- it
> >>> does not reallocate a larger XSAVE buffer or update its size/xfeature=
s
> >>> attributes.
> >>>
> >>> Assuming the target task has never touched the dynamic state, if
> >>> fx_sw->xstate_size > fpstate->user_size is permitted, while
> >>> fx_sw->xfeatures is still used directly as the XRSTOR RFBM, I think i=
t
> >>> may be possible to trigger an ugly #NM in the kernel along the way wh=
en
> >>> CONFIG_X86_DEBUG_FPU=3Dn. If CONFIG_X86_DEBUG_FPU=3Dy, xfd_validate_s=
tate()
> >>> could guard this by clearing the bit as part of its consistency check=
.
> >>
> >> We never pass fx_sw->xfeatures directly to XRSTOR as the RFBM. In
> >> __restore_fpregs_from_user(), the restore mask is explicitly restricte=
d:
> >>          xrestore_mask &=3D fpu->fpstate->user_xfeatures;
>
>
> You're right. I misread that path last time. Sigh...
>
> So, to summarize the implication with this patch:
>
> When migrating a user thread with a larger XSTATE layout, unless
> userspace prepares the destination (e.g., first touching the dynamic
> states to allocate the necessary backing storage), the side effect would
> be missing user data. There will be no notion of crash.

I think you are right. I missed that. Thanks for pointing it out.

To solve this, we can  enable the required dynamic features before
restoring the state. The nice thing about dynamic features is that
fx_sw->xfeatures includes them only if the task ever used them on the
source machine. Essentially, this means all requested   features must be
supported and permitted on the current machine in order for the restore
to succeed.

We can do something like this in check_xstate_in_sigframe():
unenabled =3D fx_sw->xfeatures & ~fpstate->user_xfeatures;
unenabled &=3D xstate_get_host_group_perm() & XFEATURE_MASK_USER_DYNAMIC;
if (unenabled) {
        if (xfd_enable_feature(unenabled))
                return false;
        fpstate =3D x86_task_fpu(current)->fpstate;
}

Alternatively, we could omit the xstate_get_host_group_perm() masking
and simply require all proposed dynamic features to be enabled
successfully.

>
> Also, relaxing the size check nonetheless still means the signal frame
> has sufficient space to hold the states fitting into the destination
> task storage, correct?

We are restoring only the state supported by the current tasks, so
I don't think we have this problem. Do I miss something?

Thanks,
Andrei
