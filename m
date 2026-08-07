Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67CA3B2FD0
	for <criu@lists.linux.dev>; Fri,  7 Aug 2026 23:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.176
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1786144386; cv=pass; b=U2SWUqrvHiElU2DcveoSlQThX3wmGz3c/W89IM9vmoeAMFbSoCTTiksPFZRk4xT/wSq5baDg0acu4v2SAYN8lESToDT4Xad/Zgl2FCtH4+AwlSEFhLug/pJAR2UXtRYkdLXi3+0rhUiZttCLUnsq+/cOnVTAVuJY0DA+doPSp6M=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1786144386; c=relaxed/simple;
	bh=YrDO0TIEsROSZaqySmgeihI5Am4LXujNxRaarDhJt/8=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=C6eI1xuJNTx+NDwojhiiIc0oDbDlmtLTIe7SqG06DtSFQ43D82n6KEhP3ZFkMssxoyqBuZUu6gTA+LRAqxr+AG/lfFh5BDANdbtRmUZau3MFG/RzAPfBSX8r6kpM2Yco/Iw6MFtBn9wizxtxauwzUsbRugKRCIvQ4olXXifi83c=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=o+TYel4K; arc=pass smtp.client-ip=209.85.160.176
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="o+TYel4K"
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-51c10e86e52so48641cf.1
        for <criu@lists.linux.dev>; Fri, 07 Aug 2026 16:13:04 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1786144384; cv=none;
        d=google.com; s=arc-20260327;
        b=JuLGQjCn4uqoPITOuwST9McH0GFEVlb/sosUIZuGILWX9wqJuFFulbc7A5G4V46jxo
         TWjUZ8Q1gCfemz+0St5JbUkuCyymoOTAS5nXwttExyWGw1CzpO0vyoblpYlD2tJFE6hw
         PmgeBzvet3v4usCFOaUlNA3ITrSSwedQ1Sw/TrBQHWVYbk85JJqJopqLj54XRT4HS004
         Bc2fhavWw4i5obTJQUT0dVSTyMRBsIQUbJO3iGWoFi6zBKSF9I0uZZs4Yll3uW5qBrv3
         0QpiHK9eJ3aT1JNfZknM89ZhTMJb5S97C0vyyvhdzR7qkISlj957Nbu6NKJdwEu1cekC
         9a7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QMOiDWgXRqWSGc4yTnpWy3FZGi9qWmrvhi5ALBxMy1g=;
        fh=WDaoehrD5if1Cz2dDHL6iBj4KJBoTzSypffzyt7URMc=;
        b=s3YWrFUq4hiLHic5jrw9yQ4e9h1T0TFCSpXAwv1ApGrJ49GGrolrBCWz/iWizbQSKZ
         zxXtCDRNIbgECUB6OL5vlmUzAXras5nd6Im5sITXUm8db9e+KZqna0sSPb0Av+lWHFoC
         owBoUSYqYu1dlE109Pl20vt1M5PV04TN36QfYEdv8HGHr5lqpoEVguNGTXCKBChQF2cs
         lbXdUW3Zlj6zuJqUXJf/NCj72OO71ymDiyDfMYXRm/Brqk0zdqzamh8MUZvQfEK0K1Dt
         PPLd/IEJOxk83+fIvAcd8QFxBCHEBN3r6+xj9BEWed6T8cvhV3siX4hoQIXT/ddKjp1F
         F3sQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1786144384; x=1786749184; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QMOiDWgXRqWSGc4yTnpWy3FZGi9qWmrvhi5ALBxMy1g=;
        b=o+TYel4K7mk8UCQff9aZp8pNimt6b/A4lPPGv1GomzHKZ1w0yENgbWSxlSc85eMTqc
         WkTzxNqLDaO9jssvhn5B9xPhpcuc4aDaUZNNmglDIl5oLN7f46QYjx7S8kjZOQ4UQfKm
         lELZIJlXKFAVMsBABEuZLRehkVjiW6A1+hQooUhdKJFrzcY3W4M5+WUWtay296iVTMSr
         c6vQsWoitxTTbL/b/95ljQlS5BjSSbwGDMDRVr1eNaOe5l+A1Gf4OitDX/mI7uuWgwmQ
         H8iOBF3FCKYXbN04xJ7LU9wGCwb58dI0Kty1eW5yewg9uGBbKknOFoAB4gk4V1Vp/zs+
         d5tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1786144384; x=1786749184;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QMOiDWgXRqWSGc4yTnpWy3FZGi9qWmrvhi5ALBxMy1g=;
        b=I6xf12sVwdNcs7fTSlloCoO71fvO7HsPx6dY9BJi+8ivtR1fmreo5wzdW5RDMp2sSO
         eUGNk96pAQeBT0yykpb5NV11/B4g8/GtqleFu0Sq10OBU+QzTel+GEqUFPoDosdKGInL
         6iVj0n10KGQ40WClgmAq7Cd/RrEwPnoX+Mra2Rw8PuAf74hnEeNxIU/RAx8KsxR/sSm+
         HBGWPyARzWNBl9yjVTrAH+OX+HsziSaSga8h6rK+ZgTJaWnfyHbUBO53cGwGFX+oaOLb
         yH0SGBzNX7N9BniUyoqle+wTDaNkVxbx3MR05z+6i9t06sgmGOgO8Ap60a7kXjAWOx9c
         pQCQ==
X-Forwarded-Encrypted: i=1; AHgh+RpG7PhX7ScEqMJRD8ZyyoMv5G+TBfpyU9fyt+HUAjqqepgLmoYrpfGhFgDvuxxFZw5MQTtJ@lists.linux.dev
X-Gm-Message-State: AOJu0YxtutC57sqE4V5xN0tmj3EHXFBMVgkrDWhTIwJ6xZfw7uLO0hGY
	dpw1EFskvXNriz8KQywqjF5kwNyc1Gxl6OR/rAUATbf+yjIb3x8Q6bXB4VvSK0xLnbO9ll9VHjD
	RrHxu2Oebua+93NL39Ox53+PshWIxo3sVeO3q4yrJ
X-Gm-Gg: AR+sD12xLjIz1EHJkQbu5/GeBQjzrX3hZJ+kou3ObIrKWhvuXmFuctWew8iMoMqS60Z
	PMtjnQ+ngRf0xvTcYggDsTXpKXQWylxP6Bb5C6Yj4rnmcya0A88k0ThVbI5tJnnG9QW5Bfmq7vr
	zcgPGimC1lq99w3UTDNbXKOE4AxHtjJgfUrb2L4HH5qbi5OJIy7DatUXJjLvbbB6+vU0uO7BhKl
	ZaHVHMIeAD+tDk07MJdF6TiKkl+8mVWHdk9IzK8U0vFmwETYtobyMxIQbZD88sm06IneLUmDx1R
	u7bYF88eQGZ2+NINye5Lemw6hcRZb/KOafKnQqs6Ims=
X-Received: by 2002:a05:622a:2c2:b0:517:5d71:84e5 with SMTP id
 d75a77b69052e-52d28104052mr383901cf.5.1786144383166; Fri, 07 Aug 2026
 16:13:03 -0700 (PDT)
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
 <CANaxB-w3m4jps=SWH8Nw19nFRSnvAhuiN=FtpebYJcULB7NXUg@mail.gmail.com>
 <1bc74033-ba54-49e1-b548-6742deedf1bf@intel.com> <CANaxB-yGA+vy5TiKqAOfN82EeXEcgMWrKrYGx-A6Tw-hJ_GEpg@mail.gmail.com>
 <0be62adf-a225-4c35-b526-6b216355797d@intel.com>
In-Reply-To: <0be62adf-a225-4c35-b526-6b216355797d@intel.com>
From: Andrei Vagin <avagin@google.com>
Date: Fri, 7 Aug 2026 16:12:51 -0700
X-Gm-Features: AUfX_myKNcBl31bveP2JLuiJuVgmGn2ienglDEk-43O51YorElrU88uLuA_-mX0
Message-ID: <CAEWA0a414V4=y4Ks7TjNUGV1R7vQCo82vRcb9_iQbGaS+C6ArA@mail.gmail.com>
Subject: Re: [PATCH 09/10] x86/fpu: Allow restoring signal frames with larger xstate_size
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Andrei Vagin <avagin@gmail.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Aug 7, 2026 at 8:56=E2=80=AFAM Chang S. Bae <chang.seok.bae@intel.c=
om> wrote:
>
> On 8/4/2026 1:30 PM, Andrei Vagin wrote:
> >
> > We can do something like this in check_xstate_in_sigframe():
> > unenabled =3D fx_sw->xfeatures & ~fpstate->user_xfeatures;
> > unenabled &=3D xstate_get_host_group_perm() & XFEATURE_MASK_USER_DYNAMI=
C;
> > if (unenabled) {
> >          if (xfd_enable_feature(unenabled))
> >                  return false;
> >          fpstate =3D x86_task_fpu(current)->fpstate;
> > }
> The inner function __xfd_enable_feature() is currently invoked from two
> spots: (1) the #NM handler on the first userspace touch of a dynamic
> state, and (2) VCPU allocation when creating an AMX-enabled VM.
>
> For the latter, this was a chosen approach for the simplest AFAIK. Along
> with the same lines, the ptracer path deliberately does _not_ expand a
> ptracee's dynamic state.
>
> I would expect ptrace to be the first place to adopt such an expanding
> context injection. I'm not suggesting it at all; rather, the fact that
> ptrace does not do such suggests there has been a conscious effort to
> avoid adding complexity around XFD/dynamic-state management.
>
> Given that, it looks less convincing without first demonstrating that
> this cannot be handled in userspace. More importantly, since this would
> introduce yet another way for expanding the XSAVE buffer, it deserves
> auditing possible side-effects.

We definitely can trigger enablement of dynamic features from
user-space, but the issue is that userspace currently has no way to
query what features are actually enabled for a task (the kernel only
exposes fpstate->user_xfeatures through signal frames, which is not
viable for C/R). We can consider exposing this information via
arch_prctl or ptrace, but I think it is better to do that outside of
this patchset. To keep this patchset simple, I suggest we explicitly
reject signal frames that contain dynamic features not yet enabled for
the current task.

Thanks,
Andrei
