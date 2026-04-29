Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1423A0B3F
	for <criu@lists.linux.dev>; Wed, 29 Apr 2026 20:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.210.44
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1777495458; cv=pass; b=hwUuuCGUQB2XJGwvVDd2div7MkQyoAjSVbZRVBo6Tpd1cjrIuUXt6XUbYRM5AR0r4WE/+KKycq0BqxQgBUl664vgcraXseVosx20jreAZoRVS4Yt/Zi2yg7a79r0fpezblBcZadEQzPGFAXPoq+gkZPMqbmqXoz35YoxZevHU2s=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1777495458; c=relaxed/simple;
	bh=VbB/PQjV2VMjjZPPCf3g4o55QMUVw+CjzxaT5Nn2ydM=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=aT7DiAByE7IgnHlakckoOTKsKeKbqUrXkj9y74o2u46kUc8lu7rEKUkiYle6ZcpTuNwMqw/ZXdu08PtGJ5RfKb59sLcZLjX5s275zoY6vRd+ztZLFU2imX4Pnqr39XVbovC4vnin3FM0usGBEUfoK52OCoB3HisAxAB/TCXAfKQ=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=iGzgcsxL; arc=pass smtp.client-ip=209.85.210.44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="iGzgcsxL"
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-7de7dc85b74so198420a34.2
        for <criu@lists.linux.dev>; Wed, 29 Apr 2026 13:44:16 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1777495456; cv=none;
        d=google.com; s=arc-20240605;
        b=cJk4opqDelTUOpuC6LbtSoW4s2BTRj5yXVPTLZ3nWCj2RmtlOfGvm7/mhI9GX3yb1j
         YDk+8T1wdNbctw3uALPjn/IdM/FQztl59C+ceT8hueSAlj3L5iTj0AsbP9lW/0fOwTVg
         T/OwgW8SEoxEfnaQ9M1XXzAxIUD525vRGQLrVeQQ62+SHNNNiBoXpGk2tQpevYsvPMy2
         R26abzHaHuc9Tx5oVQ+aEFTyxGKIUmX6q0CeQyKiLjYCqLEPEkICWDdB9klaHD2nEjh/
         RFqzx8EnOPoNHn0i5JrYfQQdhdUlavoTHpPVduY+bNGvymf1Vm2kbRCBVp88Ic4GHUrz
         hlJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9aeA/eopOCnUB7UamQuZDfMloVS/6yAyPLA2mNR0Pcw=;
        fh=G/yXfMii76qE4uoGQGAcxmYVY7Afbmd+wDBLOpDoAVg=;
        b=OFOtvhxm8VWfokDxcc+JT9gZupDlxRcUKHFoAemuIy5GBytV5btJdJkjqMVVW9jmqC
         2nDmpYx8MrSm8SLODlzLOvTjl5BzLlMHgvxIMwaofuxdXKWunnTa0RzThz9YINf+2pMq
         Du66315GMJcx9TfuV3ENcJotw+deAo6X5M15F4+o8wQm2OX51mDog0zdLoLDDiwh2ut6
         EPeqQfCPHuGXWa82JNBAnGxuBX61NEJa2B2m4xPCXQp5pimuGYMlhGsNf/O8mJ3vD6Ve
         PqW5RaMI2rP3WJb4aTuZ84xV68HP5P1hXMrtNmAnuTipPlJhJp1hjgsYeTb8ZxTLTw1Z
         HzoQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1777495456; x=1778100256; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=9aeA/eopOCnUB7UamQuZDfMloVS/6yAyPLA2mNR0Pcw=;
        b=iGzgcsxL1ql/m/ZUZRrvUDbotCPz2LwdTM7Xi2YeJLKNZhyLZm2Le9gk8jFQAByHES
         ZulHXPMowkMZH5Lq8eA7ygAlVizcWVzVnH/J9ammu74IdzwvHlwqFd3eMwwFKmL5vOMj
         irCHTI8R0ngXFOz61ePRnLbjnxuRRPApYlz6J/TbTI81QleByBoTxD6Af1swEcPkqeRO
         amV0e3RLlYL09VYn7DNVBQKCM4ZCnDK3YmXdUj/Xiq/7U8boy7Sjpk38zfIrfT6tpS4B
         3sCR4GdECc1CGhQ0KIPi0g8u4cQ6suSAuD4JnWcnstn/NQFDMKQY2QSBgc1cXZqwr3bg
         msGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1777495456; x=1778100256;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=9aeA/eopOCnUB7UamQuZDfMloVS/6yAyPLA2mNR0Pcw=;
        b=LEp9mrcl/ZU1EYJYEOWIxMky8qF6gbxJNdNdULDw9csrTDIZaFr+tNKxATBfueXoBl
         N4nvTH3R2C2O8RBEw0sOF1XRs8dWBMwEEzg45hDlKMrdQRtvAlkQWm6D68GQo6HUVup+
         +VS7WMvz3jHnlN8JGVVP7f2AXxdXnHlUiETBsPpYaJnLTH001s30CAoQnwwdJaH2mOlh
         3cvQlfJRph5juhnYDJ31DBQm86doBdICUOzeRPUdcuegZXUPNyJ9MAD4TRY90V1ln5h6
         l+FpwWUyXBjzLxYAm7p0RaEjjmfmKkmLolJ8quTgE2E6p/1fdnaYvA9HaoMU2zCwQNOR
         lC+A==
X-Forwarded-Encrypted: i=1; AFNElJ8bqT8z2zGy8LcoRGg8UieOs8+xmD3IkUjyKHr0wyJgBaYWXgWbmDawcymRRE826T60RCwv@lists.linux.dev
X-Gm-Message-State: AOJu0YyuFlhZcBCnKxvpEv/aCzkXpcJSNJIYX9cvQ9nfQRSj1Nu/buEr
	eobeNXIroF2gxUQq2c7w4FpX1Z/jXiBUivLR0Xg9Tk2pM+sudiVyacDmEXg22vJIJKkyZ8qS7gy
	2di23nxGvKBD0/TqxbiKypjrS+fM0JOo=
X-Gm-Gg: AeBDieu/9nA+qJR33vgTGpR7MddgMeDRMfIRKTvta2S977vws9SYMVDL0P+8DLAaQRA
	JRC7BaQ/SahRIa/KSV/42H8WfG0gK2d7KVSk0dw6rN11KeTw5KnYLNbDUvN9eESNgkkKnNdfX2T
	j10sIcNuCI1BsL0u0MlbXCwvf0MLOYPYYHsi/X5V29jVC2qcCeuvk8CG5ysHjugXrxiJGEyaM5f
	+XmYZQvfq93Jdl/zB/hYN0rjndPeIY5PG/c+Er2zSNtmz1VcAoVcxi3in2v6IukJvVmKD89lfpv
	qnzstEz44kgRmLxFa8+NKkjsGFFEtn5W1CVSAi0jQyVWcdxk
X-Received: by 2002:a05:6820:1628:b0:696:4874:2dc6 with SMTP id
 006d021491bc7-6967a64b074mr104266eaf.49.1777495456001; Wed, 29 Apr 2026
 13:44:16 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260429000623.3356606-1-avagin@google.com> <7c2681ee-a53c-402c-8947-e7a74f8720c8@intel.com>
 <CANaxB-xvGc1A3Ga_ASh-RZbh0+abxp4e4qbiPKcMJ5-5Wtzr6Q@mail.gmail.com> <3ef742fe-9761-4714-84d9-e72fabc5def1@intel.com>
In-Reply-To: <3ef742fe-9761-4714-84d9-e72fabc5def1@intel.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Wed, 29 Apr 2026 13:44:04 -0700
X-Gm-Features: AVHnY4KX4EQR6NGsayPvCJeSGbauqVhInymNGT28RO2cooz4r5vzRVt9RAG1r80
Message-ID: <CANaxB-y4wh3JYUctDMWVuuOz9ZhVH9RAwopPZQ39JfmxkjN56g@mail.gmail.com>
Subject: Re: [PATCH] Revert "x86/fpu: Refine and simplify the magic number
 check during signal return"
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Andrei Vagin <avagin@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, x86@kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Apr 29, 2026 at 10:15=E2=80=AFAM Chang S. Bae <chang.seok.bae@intel=
.com> wrote:
>
> On 4/29/2026 9:44 AM, Andrei Vagin wrote:
> >
> > First of all, the reverted change broke backward compatibility for
> > user-space.
>
> The ABI itself is still intact. Do you mean that the kernel cannot
> strengthen its sanity check logic? The change does not alter the ABI,
> but enforces stricter validation of the existing format.

Enforcing validation against 'fpstate->user_size' instead of the frame's
own 'fx_sw->xstate_size' changes the kernel ABI, it isn't strengthen the
sanity check logic. When user-space supplies a valid, self-consistent
frame with an explicit size that older kernels accepted, and the updated
logic rejects it, which triggers a userspace regression.

CRIU and gVisor breakages are not related to migration from one host to
another. In both cases, they were broken even when running on the same
host. Migration between different CPUs is a separate issue. In both
cases, the code that constructs signal frames has existed for many years
and has worked without any problem before this change.

>
> > As for layout compatibility, in most cases CPU A (older) and CPU B
> > (newer) have compatible XSAVE layouts in terms of saving states on A
> > and restoring them on B. CPU B may feature new extended hardware
> > states, but the layout for previously supported components remains
> > the same.
> I don't think this assumption holds. For example, with APX, the state is
> placed at the offset previously used by MPX. So the layout is not
> strictly append-only, and offsets are not guaranteed to remain stable
> across different CPU generations.

Regarding layout variations (like APX vs MPX), migration tools already
track XSAVE capabilities and offsets. Furthermore, APX has its own
dedicated bit in the 'xfeatures' field of the xstate_header.  If
platforms present conflicting layouts or incompatible extensions, CRIU
cancels restoration.

The issue with checking against 'user_size' is that it disrupts
migration even between compatible systems. If offsets match
but the destination cpu has more features (leading to a larger
'user_size'), validation fails...

>
> > Even if CRIU were somehow able to locate these frames, extending
> > them would be impossible. The target application stack is not
> > under our control, and other user stack data or local variables
> > reside immediately after the frame.
> I=E2=80=99m confused by this point. If the frame cannot be adjusted, in t=
he
> first place, how does migration work across systems with differing
> feature sets?

Cross-host migration only works reliably between compatible systems.  It
works when both hosts share identical feature sets, or in a one-way
direction when the target host supports all features of the source host
and their XSAVE layouts are compatible. In this context, `compatible`
means fpu states saved on the source hosts are restorable on the
destination host.

If processes are checkpointed at safe, predefined points where they are
not executing signal handlers, target host requirements can be more
flexible. Here, I need to mention when CRIU constructs signal frames
from userspace. In the final step, after all file descriptors and memory
mappings are restored, it invokes sigreturn with a pre-constructed
signal frame to restore registers and resume the fully restored process.
Since CRIU constructs these frames, it can adjust the XSAVE layout if
required. We currently do not do this because we have not yet seen
scenarios where it would be required.

> on one machine cannot be expected to run unmodified on an random machine
> with a different XSTATE set. Some form of translation is inevitable for
> any cross-machine restore mechanism.

As I mentioned, migration tools have logic to determine where a
specific workload can be migrated. Because we cannot always control the
exact execution point at which a process is stopped, state translation
is not always feasible. For instance, an active signal frame on a
process stack can be entirely outside our control.  However, we can
reliably find out compatible target systems where the workload can be
resumed safely.

Thanks,
Andrei
