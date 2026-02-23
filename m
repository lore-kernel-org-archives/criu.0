Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697D9340A46
	for <criu@lists.linux.dev>; Mon, 23 Feb 2026 18:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.49
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771871353; cv=pass; b=CIxaK4IS/YExBG4tH9id8r2qOu5BuFSNSAgU6VWADzeMJGAyRxu8rsfnlzlkPwpIp2z5KwmpABxEcfdCpFL7UK/yLTfiwcawCixRB0xeNwBY4DFsEgcTs6F9Mjgl//GOvaZlJQC4ucCuFAmAi5YinaN00rhSHAdxtswojv5oiV0=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771871353; c=relaxed/simple;
	bh=0Whh66IdtUGy70gmAC1xBj/5A+oOvnKahSu95aS7N60=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=TJHiUR4AdFIAU5/TYLMNxx+eZ7UIhS8sAKOMvQPlGOtY3DK1thYt9Lg2mMPHPZv2IflXJ0R7ViUybR8mVxmSsOMXZ2Iqx1mk8xbAWSTEUIC4qdqpN2xexKcE1W1/8DM1QV/rRhNPtw99Jm8hgFfk5iRQvdV6Wt2Lhxdq09knK4U=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=HVKmnTmw; arc=pass smtp.client-ip=209.85.160.49
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="HVKmnTmw"
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4138136f02eso2817978fac.2
        for <criu@lists.linux.dev>; Mon, 23 Feb 2026 10:29:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1771871351; cv=none;
        d=google.com; s=arc-20240605;
        b=Qde9NQYhdljEKjdq7Iz/6FX+L9UpCoybbr5FIPWqOzxOcSdCm2Qep7DDHH1Bkdl8Vk
         2eKUu9ke0Jzj0fg/SGKvVF6y9vfD7Lx6AqPWEoySgOqm7hhkxktctZlQqwyKupmWKFnv
         Kz/h3AeiJ8vlM6KiyNY0ReJl0xLHYaMx4ihkOblkyN1vdo438mwMviwoVwNMd711GEsB
         bE46vlMEAL0+98l2OvH/friLjxwT/hRrE7Y0nhcAqbYR+RY4J5cs/kQQa8COg7siQEo0
         Kwf/G/h0/SaY2LhwaovGwxzh6PWpM+JPhKXL+56MGduUxB/kwMATz3wOdL3E2Dq3Jq91
         2ILQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0Whh66IdtUGy70gmAC1xBj/5A+oOvnKahSu95aS7N60=;
        fh=JtAJTNxpLi9XkA6gEyEOy5AcKlz5ZQSWJRpcRcqkWAE=;
        b=D1ehSKyESlSofWUzOSfaYmbR7xm0/olrJs1QXmSxMzWHEctnH0JBmI8o+SClQPn/K6
         xGsKzvYeXL1yH2cTazybVXxL/e6o2iqT3/Y5jtxtVgeHGosWj4bPS0XSzQWc9SX1L9Bh
         4cjTSCkFn8XX+3s/JpNGpghTcAwPy2lQmKUlUZ3mEUwwnKQnyHT31IKGzXJe4ufLK8z9
         2i4AxH55FNSmViBTZwpaQJ6d+EHUpw+6zRgHHTILPJbdZNpL7xoqjxNDpGcIolXp8r3P
         AcfJuqtQkbfDYD35heL6W12thfI68LOnxQbdu1hYiOwML4CO8B5a6Eo3YSp/WS0AdCOU
         YK3w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771871351; x=1772476151; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=0Whh66IdtUGy70gmAC1xBj/5A+oOvnKahSu95aS7N60=;
        b=HVKmnTmwcT5VvztjRxI/5vVPQHs0Ef8a0I0ptUj6unMYxKJA61vuEhIEBosYtc75XQ
         ZO+g/Te9AwXC0mZknHejsF61Gc9aZGjwSnjvmAGh7V/ASJfEKuLbdvReYQt47INcpQpJ
         EY7KcLLFSEGJ5C+4AGRMjRknYwqx/AepxIIO9tErpbNj60GeyYM0zXJXop3rvgPJami4
         OP2oY/DRzb8a4EK8CTypXHnUZjXruehhLAbqLqy9c6tFO4Bl776UTNchfgRjvSCPDyyt
         O90MIc+P4WvBGf+jin60j5HtM40rY1P8CR7lgQBeFV6XNtogic4Ee2drKXwd0zFeRXTz
         tg2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771871351; x=1772476151;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=0Whh66IdtUGy70gmAC1xBj/5A+oOvnKahSu95aS7N60=;
        b=rZ2Bxb4a/K/UTsDkC5qh/w34N8E3lJAmBGWKp9RzoErDncBmDnp/Vur1j79iZdIFrQ
         LkwsFfk3rJvU3P7ffY95j6hCl363I2Dx6oYhFW+3HWcQ8l9dADVAnjXSWsf4HF9kY+98
         pC0E41Ox/WqaidYy+ZRu2f6vH8m7iefptKAIRZq0vZ5QCZwJMer1PodmQUJMbBsJU+Rp
         0PlqGjZKtl8wvl7Sfsz4r5C039tiJEEMTbAaFRpwWr4+v+RnVtRPxCgCpobSwAM7Aj+3
         ahdbhuDB0kJII7X3BNA8bfcqXGvv/DLfZ+BWAFd76SKOalI0yvJQrhkMMR8SuCwgCrDI
         os1Q==
X-Forwarded-Encrypted: i=1; AJvYcCWN0Ge8pRHerXBbT6MLWZJ5tBQcc6XahHTkx9sJ7B8QSPmni6R0iaO9rfvftnWE1+fYTWMZ@lists.linux.dev
X-Gm-Message-State: AOJu0YxlFqchvH1L3DxJq/5Pg95vW1wfOhY+nYMx0nKXQbVew2K9veaS
	jhd6c8g3pGV08xHBX7a9Trvz1gXoh+zK1CRAVdikZJHyvsWkiDAp40XJ+cJBbxFt2VOWcisGbW1
	8I1fUWbJQgFMxrIiv2wzAwQ1T/3XS1vE=
X-Gm-Gg: ATEYQzyY+XOBYQbX+WaKkQWsyvPn6QrXeMJk2dkygwIx8EZETVknqpxL+F0ppJCiFDB
	hPb+H9fS5ijh+1pGOJsadsHpENKs2umaQ5B4+a24LoaNKwPqZJ3QHOQiULAuLMtew1QlMrlBKgl
	QclYl7fBkoJed57MMPIhZFVZon59BE40diYu6E18JWS0ic0vtB1Gb6fypo4v7MLPc305AortcJz
	ijo6hznLfVK1Q8FR4GK8fLuyvLzhwm+IdeKs6f8PQLQ8mnk+SrpDWxqJjJXtSZIyZ/CNLMDhJwf
	3hyW+Q0=
X-Received: by 2002:a05:6870:a79f:b0:409:728e:3f2b with SMTP id
 586e51a60fabf-4157ac28b31mr4638255fac.1.1771871351139; Mon, 23 Feb 2026
 10:29:11 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260217180108.1420024-1-avagin@google.com>
In-Reply-To: <20260217180108.1420024-1-avagin@google.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Mon, 23 Feb 2026 10:29:00 -0800
X-Gm-Features: AaiRm516DL4wdtFRf7EQJjraaJNo9amL-ln10-8gw16pLLQ7cUL2md0iZsvWpvk
Message-ID: <CANaxB-wNJWhyM7JUKT3y0Wp73=+8XZRnSkdudxqDwEo2FaJpwQ@mail.gmail.com>
Subject: Re: [PATCH 0/4 v4] exec: inherit HWCAPs from the parent process
To: Kees Cook <kees@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Cyrill Gorcunov <gorcunov@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Chen Ridong <chenridong@huawei.com>, Christian Brauner <brauner@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Eric Biederman <ebiederm@xmission.com>, 
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, Michal Koutny <mkoutny@suse.com>, 
	Andrei Vagin <avagin@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Feb 17, 2026 at 10:01=E2=80=AFAM Andrei Vagin <avagin@google.com> w=
rote:
>
> This patch series introduces a mechanism to inherit hardware capabilities
> (AT_HWCAP, AT_HWCAP2, etc.) from a parent process when they have been
> modified via prctl.
>
> To support C/R operations (snapshots, live migration) in heterogeneous
> clusters, we must ensure that processes utilize CPU features available
> on all potential target nodes. To solve this, we need to advertise a
> common feature set across the cluster.
>
> Initially, a cgroup-based approach was considered, but it was decided
> that inheriting HWCAPs from a parent process that has set its own
> auxiliary vector via prctl is a simpler and more flexible solution.
>
> This implementation adds a new mm flag MMF_USER_HWCAP, which is set when =
the
> auxiliary vector is modified via prctl(PR_SET_MM_AUXV). When execve() is
> called, if the current process has MMF_USER_HWCAP set, the HWCAP values a=
re
> extracted from the current auxiliary vector and inherited by the new proc=
ess.
>
> The first patch fixes AUXV size calculation for ELF_HWCAP3 and ELF_HWCAP4
> in binfmt_elf_fdpic and updates AT_VECTOR_SIZE_BASE.
>
> The second patch implements the core inheritance logic in execve().
>
> The third patch adds a selftest to verify that HWCAPs are correctly
> inherited across execve().
>
> v4: minor fixes based on feedback from the previous version.

Kees,

I think it is ready to be merged. Let me know if you have any other
comments/concerns/questions.

Thanks,
Andrei
