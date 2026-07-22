Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C82B2E7657
	for <criu@lists.linux.dev>; Wed, 22 Jul 2026 00:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.161.49
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1784680565; cv=pass; b=dbWdm6AsmwMbnPqVD7GQziA20m7YfLXf0no9Skgc7tlrmVdUVXA+XktALa26zhJMm1zhNu+Wfg5WYJWoaJmRe1g2zR5dPEw60j8/ePsVlXBt6DeTGWrWWv5nC8uKKIrvTQCoyWiCE7Iv70Qn2BuwfQTL7AP2mPRUYgMnc7W8e28=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1784680565; c=relaxed/simple;
	bh=6h6F16vSXCqkK+vD5Tzw4RM2rK4HIv3UaXlbnpHnbdw=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=BGH+JeSNQPVCZ+9ST5zcFg+WLWPHCJn5U7SuvGXSDwLpW3ZJZKb1A+mS+gA3t4sJAuXfYDGjeKDFeyLd7e3h26EGaJ+yAyxoDJkv8GD2dcr646q0rw9Z3JK27IpGJ43WPBKq9NeeGhyBtNf0W557oE8lPy+0E442bOxadPCz12Y=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=pGwVRBc3; arc=pass smtp.client-ip=209.85.161.49
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="pGwVRBc3"
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6a190528769so3613169eaf.0
        for <criu@lists.linux.dev>; Tue, 21 Jul 2026 17:36:03 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1784680563; cv=none;
        d=google.com; s=arc-20260327;
        b=k+aZoTSmXmfHPCzjlAagZ84kB5S6me8IKe6e1nt4LtTJwWdPM2sSzg+ooIBLSsPiDE
         bgeQ277BFtnvLOAbMXmqddMTR/lXPcLratuejJXiyjfQzDxpRINIQJ0aoN25BkF2pS1l
         ZoWTaKlpHYMD4ZcMrNrwcm2fit+MoPXDf6N7woFEpuyvqlcfIfCBJOvZr6n8zisk+FrO
         UwXWF+rHOFqExd/9qahNar+1AcLcKEginujewAafS9RNoDvkso9gMjEROYwgQhiT/nMo
         QAp8cczuA4R9//hsznaDSydfzE01oQ20+Z0w9OEPgIiPtBLYZQMW+F4nei+APUnKMR48
         bLkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCmMqUSFRgwTcKi9hBY5h6LcbxmkFWbsiMGQ7D5JRjY=;
        fh=ArzNNIqV7PvYFAZP//9uJ47qGD3KaOI5dw7/J41YWTI=;
        b=gNGblAAlyS7la5qEiNcPhip07jbWetn3qDW09pfC5iw6fxortnAK08fMLyjS+do0yE
         rMnV1+ksuEyO46x+KN0ltHmtnX5kgbbllrFv91jIxYpLKG77xDuab/ALfxk/fv5wtw1H
         6Dgpa+gTHBf56+ALdXJgz2cl1EIk0oCrI/XAClLIP3jQnUrxGihO0pOjKMJzG8WH4dr/
         lMgKnqsupEsKsRMdh6Nqoq2gLs1FwjndFE8AlMAtwhxNmQaSHxWZ4vH0oFoXHgCQVVpN
         wJF4YvZv7U5qik7MbMpb8gmv4FCliUsznA7jankIxxVQfYal0p3QwbbXKCcfEgwSTptG
         xltQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1784680563; x=1785285363; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCmMqUSFRgwTcKi9hBY5h6LcbxmkFWbsiMGQ7D5JRjY=;
        b=pGwVRBc37VG3a13q1xwRcYBMLin4MLpihHq1lxb5QaCT556Ho/t4qc0pdzHYkgFpDa
         olLQVlS/ZBroGORATxOfZ0q7989Dgd6Bo9vIeobYNtXbTGL9QATOM+kk7WgDeJJIOC1W
         JuTCfn+bTnfM8s9NIO8gujh+44zOKNNdRw0ZlaE0sW/FJVibe+zCOhb6EsFr0WVWs9YV
         FZw0SthTHA7y8w0+6eS1GU2NRjDggO/R8nqUHqIEamRr2ZUUcwdnTt7pvrByE4SbjGOI
         Q/6BBxIxLbhSICS+BLZHnYUnk5AKBC4qdjlVYN3z5nQlczpDugALWN+3oup+qVgYhwak
         Y25A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1784680563; x=1785285363;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCmMqUSFRgwTcKi9hBY5h6LcbxmkFWbsiMGQ7D5JRjY=;
        b=fEcsMesCdGJLlXCQJo/pgK+A99QYyUtmpkWJ3HMbauqhAA5As4Ym7Gs1ZOdAlyMyDj
         fBIMyPYfTWAR16XtfjFhUJUG+vvtMfw+0VH2a5jfS+xuAomHbYGbYUXF0e877KwTaWos
         01QAeZx69cwQatNV9YduZ6SU87oDgzGgNR2S7aCkB7MoeVNgi8xkzSUmjBFURiYYzffE
         gFzAhmT1WuOMwvlmV3NwAJ4jbFHX/gJd1yLe66Mgud1j9BdcCh1LmZJBfHdhiev46Mf2
         uQ5qOwZxM0/cPTlOvgVj8Vf7rR9hKJ9lWu1ouazpv+6SuvkyiXsXWsRz68LUrkdPC1dB
         qL6Q==
X-Forwarded-Encrypted: i=1; AHgh+Rqb8GxqcoqQ/8VrDs60CBJVniCUuLVuIa73gIFq393eZuVLEwMHbAEW0wQENqBZKAFxX6+w@lists.linux.dev
X-Gm-Message-State: AOJu0YzQU1k2fdbYaHgwTFHN7Cf0+xEYAz+lExUIi/j+RptU7OVVONuL
	va7xHN0eoAUnZ/tafb2EWW/8vICkMrXt4SRrFLneUFNt3jXdWjTIWhD5yU2f13LZdh3v/JHNmoG
	hZv/RR9GwpDP47pe2mXfYJO0HAIiaIvI=
X-Gm-Gg: AR+sD1058rvspDby1NsYEA0+K320KPB5uwurpui1zi9PNF7pv6ica7gamJul5wic+42
	9uZ+VH3BNNbTBxgqCfgJHmv7guXz6V1ltoQWjCCLr4v8/yRcPz6b8f8nR/WJI/UTG6f9a70rQFv
	1kXSOeF/JSSXanhF1pexvP1+1X8YIkAaSZCDghWa2C+7tDbL81cKe0lqONY1ZrP+Lo5swYNQgAT
	cdIoosWwDjj3EgJPAeEzAe3zRZympnkmT4QIBpwJwjJ+IROjOwq2Tq8jGRw
X-Received: by 2002:a05:6820:81c9:b0:69e:2cb4:2ed8 with SMTP id
 006d021491bc7-6a5367e83d3mr10382694eaf.26.1784680562818; Tue, 21 Jul 2026
 17:36:02 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-10-avagin@google.com>
 <a4cd65c6-da2f-4ea8-96d0-993abde004e5@intel.com> <CAEWA0a47n5VUKsMTOOuXMwOZgPDMAt+1kBzbHLELAaK7oc8OkQ@mail.gmail.com>
 <358834b6-86da-4f7f-b2b8-cda31663682d@intel.com> <CAEWA0a7_5++M+aqpnzxK0PkiiaS=hT1cCBrEKYhFMydzxFC3yw@mail.gmail.com>
 <b3ecd9ab-fc00-4e6e-94b3-9f7c351edc97@intel.com>
In-Reply-To: <b3ecd9ab-fc00-4e6e-94b3-9f7c351edc97@intel.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Tue, 21 Jul 2026 17:35:51 -0700
X-Gm-Features: AUfX_mxKHq_ouX215i6VKlXGKGlH22ZfelMTKVk2QjWKsUkoEqFrIkWuQtiV8OY
Message-ID: <CANaxB-xp9wfpmueemd4vz13h0E7yWHNCzYtNG5=W00oycbuGVw@mail.gmail.com>
Subject: Re: [PATCH 09/10] x86/fpu: Allow restoring signal frames with larger xstate_size
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Andrei Vagin <avagin@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 On Thu, Jul 9, 2026 at 2:15=E2=80=AFPM Chang S. Bae <chang.seok.bae@intel.=
com> wrote:
>
> On 7/7/2026 1:27 PM, Andrei Vagin wrote:
> >
> > With this changes, the kernel will correctly reject signals frames with
> > MPX states on APX machines and vise versa. If a signal frame contains a=
n
> > MPX state, it will be rejected on an APX machine because XCR0 will lack
> > the MPX bits, causing XRSTOR to trigger a #GP. The exact same thing
> > happens if a signal frame containing an APX state is brought to an olde=
r
> > machine. XRSTOR explicitly triggers a #GP exception if a bit in XCR0 is
> > 0 but the corresponding bit in the xstate_bv field of the XSAVE header
> > is 1. This hardware enforcement occurs regardless of whether the target
> > bit is present in the requested-feature bitmap.
>
> Okay, in this regard, the interaction with XRSTOR in ring0 is ultimately
> what enforces the consistency check. Rather than trying to interpret the
> frame, let the kernel XRSTOR validate whether the image is migratable to
> the target or not. Perhaps, that's your perspective here all.

Yes, exactly. Regardless of this change, the kernel already relies on
XRSTOR to validate the actual state. check_xstate_in_sigframe() only
verifies that the extended state is present in the signal frame and
performs consistency checks on the fx_sw metadata, without validating
the xstate buffer contents itself.

>
> > Dynamic XSTATE components (like Intel AMX) require a process to
> > explicitly request permission via arch_prctl(ARCH_REQ_XCOMP_PERM, ...).
> > During the checkpoint, CRIU detects which dynamic features have been
> > enabled for each thread and saves this configuration as part of the
> > process image. During the restore, CRIU invokes arch_prctl() on threads
> > to request the identical dynamic XSTATE permissions. If the target
> > machine doesn't support a specific dynamic state, the restore will fail=
.
>
> The permission request itself does not expand a task's fpstate -- it
> does not reallocate a larger XSAVE buffer or update its size/xfeatures
> attributes.
>
> Assuming the target task has never touched the dynamic state, if
> fx_sw->xstate_size > fpstate->user_size is permitted, while
> fx_sw->xfeatures is still used directly as the XRSTOR RFBM, I think it
> may be possible to trigger an ugly #NM in the kernel along the way when
> CONFIG_X86_DEBUG_FPU=3Dn. If CONFIG_X86_DEBUG_FPU=3Dy, xfd_validate_state=
()
> could guard this by clearing the bit as part of its consistency check.

We never pass fx_sw->xfeatures directly to XRSTOR as the RFBM. In
__restore_fpregs_from_user(), the restore mask is explicitly restricted:
        xrestore_mask &=3D fpu->fpstate->user_xfeatures;

>
> If the restore path manages the destination fpstate before XRSTOR
> somehow, then this dynamic satate example isn't the case of migrating
> from larger to smaller frames. But I guess what you wanted here was
> stretching the "try-and-see" migration model to cover learger-to-smaller
> xstate-size transitions as well.
>
> But again, from the kernel perspective, I feel this relaxation needs
> very careful review and auditing.

The kernel doesn't validate user xstate buffer contents. If there is a
concern that an unprivileged user could trigger in-kernel exceptions or
restore unexpected feature states, this change doesn't alter anything in
that regard.

ps: Sorry for the delay, I was on vacation.

Thanks,
Andrei
