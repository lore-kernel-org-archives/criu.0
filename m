Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D4AB36997A
	for <criu@lists.linux.dev>; Mon, 23 Feb 2026 18:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.179
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771872417; cv=pass; b=j0g8wtzxbbj9sR/zYxKq5ly1GqW0JWlYI6APZjrdHbMSw/EQ8plhL/VQMZT9OBvgipNAGiYLzYGscv87AujL/ALItYq1FBaZ9o06WJXtySjU1ttmQ0Dx6cjJPJmoj8CUX2xjCNrwlSQ6JzJ+nPOf0Vw9292LjpjeFKfbdhEU6Q0=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771872417; c=relaxed/simple;
	bh=P3UG9mvNrfYDeuyzjQ0ukwHO1Mm+f5Sb9I1khtW1E2k=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=aM0vAS4/d/T/5e9zSv1N2IkQaKmUdA04IhVaJGorNjeT5Km+hpJ6R3xBTSP8Pw4l3o852d9rnu5t+rwCN8S2WqOw3mSWbZfavfjQfEciTZbnIO2rW1tzsEnh3CdzX2197MrXM6T9aJOhy59ufbQYRLuYlpFipgts+XSQ55vvP98=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com; spf=pass smtp.mailfrom=google.com; dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b=OZmIsKUI; arc=pass smtp.client-ip=209.85.160.179
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.b="OZmIsKUI"
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-505d3baf1a7so41101cf.1
        for <criu@lists.linux.dev>; Mon, 23 Feb 2026 10:46:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1771872415; cv=none;
        d=google.com; s=arc-20240605;
        b=UOKZPAiyZAzMbuBb7v9Gv59EWH+cjkEhjx7hE2cFuudyIHPXGzJYfNnlfJx4RbAbBa
         64aeRL8s/1TL6iEyTKtX0T18M2PLzf2I8O35zvwm67BEpeOMIyR0OZNUQZxnV9xjYRkN
         Y187Zi1kHHXv47BU/wclkeUNwYjgaKgZHuad0+5OrHHuwfM3rcOi9I/fsJYHpkqLfhJr
         CWdcTp/iMwZ1EyvNYPVp3SVKsY9C4KGiKPbU4AoP/0pm/2Rbz1yjfqdmMGPpA1WaS1Ue
         gCqOvNJxNoT/xy3Po/OJUIec0jD6f6NAd16Wu4mAq89vH4n4Ha+nIljgoY0XxMJWaipg
         fvwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mRX0BY/UJniKsgEk3BGWT1meRYUlf1NhVT2ymB0E8TI=;
        fh=4mJAfdUu1o4q8oWIJCJEJrIPfYls136QdpXgo6Xs0Ik=;
        b=ENFNr69Qp2j8NhnrLCFzREWxLwZi/t0XSzA2X0tSw5SFdwSjaI9YKNylB2AWY3T38d
         Zp60FbW2kNnRSfLOFphcIxICEslfD4ltewXuZYrMdyFRlBKUupSacpshE1iexWlYNa3n
         kJeoEg61bVC01E7r7PvFQcaE7aqKnaM4Fdf4x7HffjOe2bi6+EKXM1WETrN2Ti82xJPW
         AO6iUH5tMYPjG69lSMdNWm02ZXmUE1Xh7cgzAn4h6lmJ/VSrKXAeyyZkLcYNu0xSx/aN
         FB9IzleJYaNEOEMnGkKah2lXjeD+O33QqGarxGgtWyh4nnMMS7StrUcV3tmIDLq0f7kT
         +tNg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20230601; t=1771872415; x=1772477215; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=mRX0BY/UJniKsgEk3BGWT1meRYUlf1NhVT2ymB0E8TI=;
        b=OZmIsKUIePOgOEi54Ie96YWD8O4u9k1stgvoa4TMVu0aGJMRlA/syyUf8GgGkG/57Y
         xM8OvigYg0iJFhPWs+b4l6Qf+RMWR0JegQgJV5peAfZWzfgiZXRLfcVeqV4tVCa+ijX3
         rMs6SNo9bE4GO1LEwVbIw7K+mgGND1G8pj6J7dib2xPMwkjyJqtfFGOAKxvVhlI2nAJd
         dUU2szN7mLhKIsK7D7/phJn7KIFyhodeBLdFsCsrL9N9+cWJ1EU0W8H4u/CLvljPmWzM
         iXZobZx50oSgNEkhsu1CqjCEjHVIO2CEXNlIXArZbIboFphe7X/2UcAWSjvsbvvb5His
         gBWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771872415; x=1772477215;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=mRX0BY/UJniKsgEk3BGWT1meRYUlf1NhVT2ymB0E8TI=;
        b=iQ0xOKmPDuGWiOQDmnEsBGxRx+KwXbfBntYhuKMEFx5NWPWgnjcxvNN3a7wE+JbZ6w
         3P1EXA0U+EqsrWxWaXS7q6ChihM3iLuM9IYITcXRFbSULyJ97cJNSeHtXR+uqna+dOuA
         bKGsj/1bLFp0gwU61tEi3sftsvBn0yHrtsuMFYnr6E1vz1LaO2xW9KuDGbVnjerZws7I
         CSkOABdxBXN4ekhoZcqT+fw2c0cBhbVORbYINx3IcftwU5MZzBWhXAhqPKvXoduH71HF
         54U3e9VwZ3xnAUEfEexi0hqNk8Wel2yq+4QFPKu60bFjdCt9Xu2c054006W7rkFcpvrU
         cB1g==
X-Gm-Message-State: AOJu0YwrDQt9OF1z7mB3+h5aIteUy4LFcxDZC6ltqlqb6VfammzJidz4
	9x3OWu77hOTKeEDQ1lGkvjdtrjp0tCYXenkCJj2a8n6Epwbfj/QLU7gL/uoOnyxPOKbusOUDvof
	4sbEELNDEqRPYoDmp6XZJIyKzYYMYgRAEubQUn48W
X-Gm-Gg: AZuq6aK0oE2owZEdfdGCNIlxW0KcHmKlaKVdqwzPiNM1l04SBlyXozrnrFw8+p9aLJa
	VWwEEiR8DaF2AxEMtFI6h/dTx7ZKuFTBL3G33mr0tN7mboYtdn/X5m0eMzYb7MrXfMDo5Xbd9RO
	SzjZrX1ITETu8F+zU/9d6rQILXZ0aB1eRh1uVohzq2drhQWJ6QLz4XPjpRFjpu4pLST5Ro061w8
	HSyKKKf+20dBQNDAI0Dsj6hqte1uJPF9NAueHd62HFYtMNsgRjt54LiHd3y8yEzY3/laAh8+QSg
	FvE4Vwg=
X-Received: by 2002:a05:622a:2d5:b0:4ed:8103:8c37 with SMTP id
 d75a77b69052e-5072c9f5945mr532391cf.12.1771872414181; Mon, 23 Feb 2026
 10:46:54 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
In-Reply-To: <20260220120514.4540-1-tvrtko.ursulin@igalia.com>
From: Andrei Vagin <avagin@google.com>
Date: Mon, 23 Feb 2026 10:46:42 -0800
X-Gm-Features: AaiRm516nuSG9s4Fd2pYNEFli1CTn1n0VXxQRmejVt4RtmG5eDhntsHv1m5fJlE
Message-ID: <CAEWA0a4ghpPeQjg1ETiQysGj5agfWwJRvMbWzhrYL5r8WZ5H7Q@mail.gmail.com>
Subject: Re: [RFC 00/26] amdgpu plugin render node only discussion
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, David Francis <david.francis@amd.com>
Cc: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

David, could you or someone else form your team please review this
series? All changes are just in the amd plugin, so I am ready to take
them after your review.

Thanks,
Andrei

On Fri, Feb 20, 2026 at 4:05=E2=80=AFAM Tvrtko Ursulin
<tvrtko.ursulin@igalia.com> wrote:
>
> Hi all,
>
> Long story short, I am trying to make some inroads towards having a worki=
ng
> checkpoint and restore for render node only applications (ie. no KFD).
>
> Plan is to write test scenarios in an increasing order of complexity and =
make
> them work. Those tests can be found here:
>
> https://cgit.freedesktop.org/~tursulin/intel-gpu-tools/log/?h=3Damd-criu
>
> For those unfamiliar, once built the list of subtest can be obtained like=
 this:
>
> $ amd_criu --l
> open
> one-bo
> map-one
> mmap-one
> map-and-mmap-one
> map-mmap-fork
>
> Each test will pause after the setup phase waiting for a return key. This=
 is the
> point when they can be checkpointed and restored. The tests are in the or=
der of
> how I was fixing issues one by one, give or take some details.
>
> Without this series nothing works, while with it, they all pass (last one=
 is the
> superset of all previous ones, or the most complex test):
>
> $ amd_criu --r map-mmap-fork
> ...
> $ sudo /usr/local/sbin/criu dump -t `pgrep amd_criu | head -1` -L /usr/lo=
cal/lib/criu/ -vvv -o criu.log -j --link-remap --tcp-established --file-loc=
ks --ext-unix-sk
> $ sudo /usr/local/sbin/criu restore  -L /usr/local/lib/criu/ -vvv -o rest=
ore.log --shell-job --link-remap --tcp-established --file-locks --ext-unix-=
sk
>
> Subtest map-mmap-fork: SUCCESS (6.310s)
>
> However trivial the tests may currently be, the combination of them and t=
his
> series is supposed to be a starting point for a design discussion since i=
t
> appears there are many issues to address.
>
> Having said that, this series actually starts with a fair number of clean=
up
> patches which can be reviewed and merged independently. Or I can easily s=
end
> them as a standalone pull request if that would work better.
>
> Only the last six patches, plus "plugins/amdgpu: Add plugin to inventory =
even if
> process has no vmas", are the ones with fixes and hacks which make the te=
sts
> pass.
>
> In no particular order the main issues I currently see are:
>
>  * GPU discovery with no KFD open or present
>  * Rendernode VMA handling
>  * VMA handling with forked processes
>  * GPU VA conflicts during restore
>
> Some of these may require changes to CRIU plugin parameters and input fro=
m
> CRIU experts.
>
> More details on each of these topics can be found in the respective patch=
 commit
> messages. I will also gladly expand on any.
>
> For now I wanted to test the waters first by sending this early and see w=
ho is
> interested and to what extent. This is far from a working render node sup=
port
> but it illustrates that such basic scenarios currently do not work, that =
I think
> those basics need to be fixed first before proceeding with anything more
> complex.
>
> Also, nothing in this series is supposed to negatively influence the KFD =
paths,
> but with a disclaimer that I did not test that side at all. Suggestions o=
n a
> suitable KFD test program would be welcomed.
>
> Tvrtko
>
> Tvrtko Ursulin (26):
>   plugins/amgdpu: Fix one error message
>   plugins/amdgpu: Remove unused current_pid global variable
>   plugins/amdgpu: Remove unused new_minor from struct vma_metadata
>   plugins/amdgpu: Fix drm pages size header
>   plugins/amdgpu: Fix logging of failures to open files during restore
>     init
>   plugins/amdgpu: Propagate failure to save buffer object content
>   plugins/amdgpu: Close the directory when image probing fails
>   plugins/amdgpu: Close dma-buf image file if the read fails
>   plugins/amdgpu: Check images were opened successfully
>   plugins/amdgpu: Flatten amdgpu_restore_init a bit
>   plugins/amdgpu: Fix error handling in amdgpu_plugin_drm_restore_file()
>   plugins/amdgpu: Add error handling for seek operations
>   plugins/amdgpu: Consolidate vm_info collection
>   plugins/amdgpu: Remove plugin_log_msg()
>   plugins/amdgpu: Add plugin to inventory even if process has no vmas
>   plugins/amdgpu: Move drm file dump and restore into helpers
>   plugins/amdgpu: Use the load_img helper in drm file restore
>   plugins/amdgpu: Convert away from libc buffered file IO
>   plugins/amdgpu: Use save_vma_updates for all call sites
>   plugins/amdgpu: amdgpu_plugin_drm_restore_file() does not need to use
>     libdrm
>   plugins/amdgpu: Enable restore with only the drm node open
>   plugins/amdgpu: Handle DRM render node mmaps
>   plugins/amdgpu: Consolidate shared memory handling
>   plugins/amdgpu: Store VMA data in shared memory
>   plugins/amdgpu: Hack to save a fd number which works for vma restore
>   plugins/amdgpu: Hack to work around GPU virtual address conflicts
>
>  plugins/amdgpu/amdgpu_plugin.c          | 856 ++++++++++++++----------
>  plugins/amdgpu/amdgpu_plugin_dmabuf.c   |  17 +-
>  plugins/amdgpu/amdgpu_plugin_drm.c      | 125 ++--
>  plugins/amdgpu/amdgpu_plugin_drm.h      |   5 +-
>  plugins/amdgpu/amdgpu_plugin_topology.c |   2 +
>  plugins/amdgpu/amdgpu_plugin_topology.h |   2 +
>  plugins/amdgpu/amdgpu_plugin_util.c     | 106 +--
>  plugins/amdgpu/amdgpu_plugin_util.h     |  17 +-
>  8 files changed, 636 insertions(+), 494 deletions(-)
>
> --
> 2.52.0
>
>
