Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F61126C03
	for <criu@lists.linux.dev>; Wed,  1 Jul 2026 00:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.170
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782866906; cv=pass; b=F8jsL2EV+rSTEs9BswC3e8m57TVaAaBAhUm2uaiXQ5EPSeHhM75EJPEo8lcaOVllNfIex8td4FDuZYBLPfZ0XJjmtfgqiNrODVpG8fIhiJ3R5nXUiz5Dju7QfudBfhrTEUuhZe+jX5iJEveyyewT/dSiwWLshYykBZxwi9RPr5U=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782866906; c=relaxed/simple;
	bh=6fnDREJewlbSHRIJyiNvRsoWb/ggFfW2YuCXo9FwXXc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=YQSKq8Y2tcXUJDhCa6L/IEsQwZOd9mvkHkoLhjtSMfYKOJBsLVaakANKOHg8Nya5H9fkhHT8IozoP9OxS9Wwt/rKWsOLQI626vS6L4sT8Ao7himuTkPbH97MOBVJ7D03PzjPwZPhHG8ZFu9UeJpPxNYJrAVJa/8cPlMxmGnfh90=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=uqN0Z1WC; arc=pass smtp.client-ip=209.85.160.170
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="uqN0Z1WC"
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-51c10e86e52so71671cf.1
        for <criu@lists.linux.dev>; Tue, 30 Jun 2026 17:48:25 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782866904; cv=none;
        d=google.com; s=arc-20260327;
        b=A9K+Wnojp4BKdxXA5buKYRcKaqTaweXR34jqrotZ62654yQHX6rs4po60P5aqtXF1e
         +zTAeEE1yZj7vue4cAh6xjcHiswm03lewqx6M1nlog2qJWenTv1qqwtAVd/diDhm3i58
         opHJpwn0Wo0Hf5Zy/HltPt3Klr+a2VwKVuee9zqqRRYgu7CbVqyw+0u1zckbGZLftSBV
         qFi7bt9FTf/uVnYjnmU+oMYfuZq3Ze4ydNykkvEJJYlXNbcjOzdJOwrMVz/JXH6ZfGbR
         TrYYxcwG8AUjTX0hl/Vi4eYamn+aR1RmgFHHPAcHK2in2NrJtxA9LL0UUhRZgm7VokPv
         0w9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9KusDB8HgmaZed7dytpjApCu8vb+Na/sqBrONLga/KM=;
        fh=qpLXeP20mS62bDbWG6qnKA1WjwVcXjhDE+KwyYSEzTA=;
        b=fcJvo9CSAFGHnG0gH3475ajoaluyu+srNluMjfhpbt7GlwSyeAlCctRjZe1sYY4OUT
         5PEOqCljzWx3xEYiK5AFxHuks5MZiQtN4IamOu2cinQNYfyzIlNdVA6bBxcnCt/v4Eis
         17dESBNRaHbemI3yHFN5AHvlnC330TFkb6/1e/8bwux7R2XFGKOYlvDHpU4VMVsEU+My
         /l40U4rmJz2xEe8sj2pjg3mu6Zv4jnZQju8X2M47xTJe0c11uilx1kWFOWj56xxXlylZ
         v28OzVx7drhOw7pQwElwATmdZxxPYJqlV8yAZ+IpqTjVfVWtUG+e7Fj69osZ0yWn7RXL
         mYCg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20251104; t=1782866904; x=1783471704; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9KusDB8HgmaZed7dytpjApCu8vb+Na/sqBrONLga/KM=;
        b=uqN0Z1WCrGnX5DWkLyYVdEIK8C8JK/lKVQa2w2gIL2YUKlwQ8DlXVjO5+uD6Q4elAW
         EGVNAMsnkM9yBO83QwDaCcAyELBNECRSBD3cN1VZO+QyMEXnuE16x/CS0ljNppR2ey6d
         i3kO3MKR4zbF5j9pjboil4iGGx71x8KhPakhWrEY+DLR95xrhQ/VM36sd5QycvlTMS9W
         O2eIbv7FbU9X/gcGFJDODrutNYq19VksnfCKYh134rg3qJ24lxSgnOq/JEMXM5CKcjtR
         L+Dti/5ydb8IvwTCwjRxb62dP4AY4h2xzqS4yJJIXwR7CXXKBth2irMc9aKAlrLOT/Hy
         kfPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782866904; x=1783471704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9KusDB8HgmaZed7dytpjApCu8vb+Na/sqBrONLga/KM=;
        b=WRxlDk1+5L1+8MWMrd7kONrOcZZ4X50JXcCUDZWUjGFOxUPqQzYvYUXgiGKk8ELoGX
         mWMaoak1BAOL08J6zjaDAW/USOJysUMq3BYfeAL1ot0d3nEqid8VdPMUdTS8X+TQ3KE0
         Ws/9C/dFghyCZHLE4LngRuu72JUguGQ/bF+hJ9XUYvN0TQKYzRLiwiDi5ZTwIuZSF6rm
         Avj9M2TutQmpU0r6NksQSCWZ9x2hG3+svbwuFqsRdjqxoO9HLkp6Gfuw20hhmi9L881q
         OOW9Nmv93vcTATDew8kkXrpcMm9kfR5arVv63D+Zn5On0XVqGcQAC1ofdErvnqjqOGGo
         CfEQ==
X-Forwarded-Encrypted: i=1; AFNElJ+yXGIP4es2VcZK51fbhJv7I+IL8pBv6LG3jYUGZmNdz8CqOITWUJyNekmWzkxTZIjH66LP@lists.linux.dev
X-Gm-Message-State: AOJu0YwNVRuwtYywpwEZsQSROk0P4cofA92c0e5IvARxcDNr+/d+Bgww
	qhMJxTo1ll+KH65WK4rk/4OXaOVwQEdcP89Tk0HQYKLR1eDZfawoD5FDN+UB4TqVZvbmxoRgKi0
	FNGfb0eUIGsZbuM+AUS5dvTKsuRXBxpZB4LwwjqmT
X-Gm-Gg: AfdE7cnDcPnMjVuWTftkR2nvCf/JbYNpKOtClIkKSXaMnOTe7zTl2DqCqVb5ktgUBCa
	uD4MYPwrfihPBivZ/WNuIJaL/ISCQGMGRLzh5cJD0rq8tua+ZUKXl3IJrUORwhV6jMM+QWMiqqc
	EPYdHO8sFIfqBKdu9Ifw2zx/Ds3aI7u/esHj1lc0PSHrrT/k3+E/fR4bz+YLG6uGjCchTnKjEPE
	PgfKYPvJOK9XWQ7l5gRh78/ChZo6ZEipH2tWha9M2owf2AOYeIzBK8Xu6M0RwtXDA+O+TM=
X-Received: by 2002:a05:622a:c01:b0:516:ccc0:ee38 with SMTP id
 d75a77b69052e-51c24a73f49mr133701cf.9.1782866903905; Tue, 30 Jun 2026
 17:48:23 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-10-avagin@google.com>
 <a4cd65c6-da2f-4ea8-96d0-993abde004e5@intel.com>
In-Reply-To: <a4cd65c6-da2f-4ea8-96d0-993abde004e5@intel.com>
From: Andrei Vagin <avagin@google.com>
Date: Tue, 30 Jun 2026 17:48:12 -0700
X-Gm-Features: AVVi8CcN7a4Yv69FIeEyg7NNS-ew02FAiCA4ia38zSK2Fg2UTDVO7AJPhKS1DaU
Message-ID: <CAEWA0a47n5VUKsMTOOuXMwOZgPDMAt+1kBzbHLELAaK7oc8OkQ@mail.gmail.com>
Subject: Re: [PATCH 09/10] x86/fpu: Allow restoring signal frames with larger xstate_size
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Jun 30, 2026 at 12:24=E2=80=AFPM Chang S. Bae <chang.seok.bae@intel=
.com> wrote:
>
> On 6/15/2026 12:37 PM, Andrei Vagin wrote:
> > The kernel previously enforced that the xstate_size in the signal frame
> > must not exceed the current task's fpstate->user_size. This prevents
> > restoring signal frames that were saved on another CPU (in case of
> > container/process migration) with a different (larger) set of enabled
> > xstate features, even if the features to be restored are compatible.
> >
> > Relax this restriction by removing the strict check against user_size.
> > The previous commit introduced infrastructure to calculate the actual
> > required size based on the intersection of requested and supported
> > features.  We now rely on that validation and only require that the
> > provided xstate_size is sufficient for the active features.
>
> I appreciate the effort to document the contract, add regression tests,
> and tighten the validation logic along with the revert fix so far in
> this series.
>
> But I'm wondering this bit of relaxing the checker is really necessary
> at this point.

Hi Chang,

Thanks for reviewing this.

In our previous discussion, I explained why the state translation
approach doesn't solve the problem: in-flight signal frames on user
stacks cannot be translated. When a process is checkpointed while
handling a signal, there is an in-flight signal frame residing directly
on the thread's user stack. There is no way for userspace tools to
reliably discover arbitrary in-flight signal frames embedded in stack
memory.

We want to support cases where processes using only cluster-wide
available features can be migrated from newer to older CPUs. If we
migrate from a newer CPU (larger default `user_size`) to an older CPU
(smaller `user_size`), enforcing `xstate_size <=3D fpstate->user_size` in
the kernel unconditionally rejects valid signal frames.

An fpu translation mechanism already exists in CRIU to restore current
per-thread FPU states, making it possible to migrate workloads between
different CPUs even today. But there is always a risk that a process is
migrated at the wrong moment (while running inside a signal handler).
Without this change, failing the size check on that in-flight stack
frame can trigger a state corruption.  This patch eliminates that risk.

>
> With APX, userspace can no longer assume that a higher XSTATE component
> number implies a higher offset within the XSAVE image. Going forward,
> migration software will likely need a more robust approach that
> interprets the layout and transforms the image when moving between
> machines with different layouts. With such translation, maybe further
> relaxing the kernel-side checker isn't that needed.

I think APX was designed to preserve backward compatibility cleanly. And
I don't think that we rely on the assumption that a higher XSTATE component
number implies a higher offset within the XSAVE image.
`xstate_calculate_size()` already finds the topmost feature by offset. The
only reason the kernel needs to know the required xstate size is to
correctly pre-fault the user memory buffer.

While APX reuses the MPX space in the xsave state, it introduces a new
feature bit to indicate the presence of its state, which is really what
matters. The actual register state that gets restored depends on
`task_xfeatures` and the header's `xstate_bv`. Any attempt by XRSTOR to
restore a header containing unsupported feature bits in xstate_bv
generates a GP fault. This cleanly traps in restore_fpregs_from_user()
and fails out, triggering a SIGSEGV.

I completely understand that some features may be deprecated in the
future, but I still believe that for non-deprecated features, component
offsets should be fixed across all CPUs within a vendor's family. If
this assumption is ever broken, even standard KVM live migration of
guest vCPUs would break.

Sorry if I missed something. Maybe you can give an example of when
this change would work against us?

Thanks,
Andrei
