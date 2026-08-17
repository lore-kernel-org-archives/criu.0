Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB62B45348D
	for <criu@lists.linux.dev>; Mon, 17 Aug 2026 16:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.47
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1786984588; cv=pass; b=Wh3ugbuQlq4Mh/ovfewuyGBcHdPgDHRzu91ox+w398ZmbFNuMBLe0lmqN4QwlhTrhyPpnUUiuGvet9M4XHlMCnQaKgESPlHlPQBp+Y9NMLG/TyiZWaSizX7yQZII8Eyf1TRfg6XUHFpEjwYt1hR9kwOZlJyqaJVZ5AJFDnn+QlM=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1786984588; c=relaxed/simple;
	bh=g10w4xahRcy1CG6hRTpiVT8AwhbJ2gw/zSjfEE/Z01s=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=MFzPBPjChFxjIvx8CrlthtUBjYSNqorlimI7Dyv/MZfqNBcl+Q8MQpQhM4/DLjZOQssHuMUFsXQWx3xJRTcmxF+usdLtf/nFnA5zDw+iMg4nrnOQ8cAcM3vY/q/MTy6aPhW2GoUcpWfKODXHeSChLPCLyAuXJ5b411Wv6vnvJQw=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=s3CXqDYS; arc=pass smtp.client-ip=209.85.160.47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="s3CXqDYS"
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4563ac048f4so2118079fac.0
        for <criu@lists.linux.dev>; Mon, 17 Aug 2026 09:36:26 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1786984586; cv=none;
        d=google.com; s=arc-20260327;
        b=kj6RZc9olPSjbvOFK1MLVbs/7evVxa7A7IHGEQs/PfbXFsFjKJYVwiPaHzjWLPgDXs
         lsJ6rmfzNpGCCE2kc2wQzeUTQ5UsrAAbQ5Bid/ulSuMZL2BHeQk6yG3iCQ4VotNutswx
         nriflp3e/Licu/tHcBmK8lo+rVV6IPTgsu64m7C0pCzi0VbIr9j1SgmqjX8N6gr7vB4j
         kuJy+oSEB6SEy9L5vopxpRKYej7CcVCVypnTqW199UCgAuuwQ/ytQrvxsqSmI9I7Mgdm
         unJdxh4MbQlkCKNo2V8GDG/NSrfBuqGjmu4erGdb7W6Kb+e6MYMrfCB4pzg8fE2ccnkL
         83fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=924/KJhtWEJtbFfBWR/k+XwZ0siVIdELnHc7pK1D1VQ=;
        fh=PKeGdTdolrHLI4xulNToetZ7ejJ3w1dksSJmNG50e64=;
        b=nWGKF8a05ehj/eRIVHmxdaRCaj7PFvp0XlQYKEaZNell5P0t4JoANd9Tg/b98VBOaJ
         Q56PW8HkbsWnNMjwR1BmvuGrmTwgd1wsMWa5lySNa0gEr/akWsXJ8zO8JVVogZTGB+Xt
         hxqbm8qY9vGTrDaQz7l8zezmHyhRBC7ehln2Imu1GijnIsTIsbawiaPnpBJON8jNok9/
         qqb16K6JAjZUQzhex8pivAA8ihhl9zRI9DAsSjwA7YggWS1TQXdeDqlX/WleJiYef7vN
         saCuN3a6f1PxyZErY91W0UjLJYsMPqCK5MeYlpZkOsWjGsJVVc1htdHa0RKye7Jpl7j7
         O4cg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1786984586; x=1787589386; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=924/KJhtWEJtbFfBWR/k+XwZ0siVIdELnHc7pK1D1VQ=;
        b=s3CXqDYSldxPfjrNr3aE366bOz9DbY+F8LPh7Uy28crnJPDu+2wyVtnoEZ0+SqQbJl
         5g2X8GriaiMDMcjOZW82IE4WUygKLDhDXWKgG8QckDMrS2A8Xx2hVt6WYteKq+yJXLYg
         Y2WBW9SJWCjfN2qjnJMK7pn4TURZ6K3TqLh2yAjJn0MenMZkHHdO78M9q1vOop2Q9hAW
         +TkdRxdTG4zcy2Qk3PftCndAkqPhHsqEH3+1Pvi9raIXLKf9YVqCfho4FzPMqm3j/BFH
         A9QbO27pMaBLPP/CiJlHItZ3EDz86j5w6thlKW0AdIiN1XlclJ48+iF2PYzKDU6hIgZK
         mNaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1786984586; x=1787589386;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=924/KJhtWEJtbFfBWR/k+XwZ0siVIdELnHc7pK1D1VQ=;
        b=MF0OVatfbEc/nNK6N2r8vGSC4gJ6lPkv2YfYBeJMPw585SgJR6mhXPUQdwGnwpWv96
         syUaKnURr/beqVVU34l3fqxQ/DM0ZxUo/sbrPwpMeRaQTHaiM94bOwGm5vAWmgieZurT
         DgLnJozFGKsHTAcXyAIn0TJEuqvrr3mm+lukd1a0T7g+hZ2/ANAPsoDIWoiiwlT2Z4mB
         x3ca4I8t+nVEJvJ+xxHqoOYUZfVWJfdb6nK2WKQoGHQmrS84mkbopkMHSd1WepD9J6Cg
         tm6OPoMbf5XWJQCvCFgzzRp/4+XlmcGYE7LKbl7RrCdNZi8XeevdX5M4szeuWz229xyP
         z49A==
X-Forwarded-Encrypted: i=1; AHgh+Rq2jljgJhE0h6we6oK4i/+8ZGhVcqRXDlawvGMA2IPMDxwrncHZevpx9A1rgHWe3WjqxSvr@lists.linux.dev
X-Gm-Message-State: AOJu0YzXK532/C3rWP7BzLMENsZteIFvKPJ1U9+63WK7oGTTUNI//Py/
	LEpImGcn2j2b3QNnZ9hsxn3btO40r02InireWndb0qONJN/w5eIEd+BJJKCxu77SyZEitqKX0Ut
	oHN2LKOyczne73yvQgh0ztA43UT1vlKk=
X-Gm-Gg: AR+sD11O75PgGYY7bUSNsjkg6lnRyoE6AGAYgnk3n34gz/NtzbyT9Z2MQ1p9Of01VSc
	Qhj5LeznRdNCAX+WciDsgNPoQFS75dn4NxhirOyk9IW/eXXHpc29sMl53tHpxaEXI6KGfutHiMP
	cz7aMLu/ZxPXuoQqon5OtlOJ8g8pasXYxLyxRtC/vjTBB6C7EBOSxfS2FwChbAMKsZDVTCcVvzr
	GRRDdZ/PmJWz6Yce6y7Xcklp8URnKKciaEf/cxmq+yhnc8KwitCLZpbgoTcxNLvydEkpO4NM1D6
	JFsJCf29Ghy/XcX1wTvFSUkwFaEZD/fQM/enx4Ouw6o=
X-Received: by 2002:a05:6808:1385:b0:4b2:8e24:799 with SMTP id
 5614622812f47-4b28e242366mr3937989b6e.17.1786984585554; Mon, 17 Aug 2026
 09:36:25 -0700 (PDT)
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
 <0be62adf-a225-4c35-b526-6b216355797d@intel.com> <CAEWA0a414V4=y4Ks7TjNUGV1R7vQCo82vRcb9_iQbGaS+C6ArA@mail.gmail.com>
 <50bcc6cc-39c7-4207-aa0c-0b1007d97b30@intel.com> <CANaxB-wEO47Yhv-QBuzOohTWMjkofRg2O_iV-7sF3rcvpO9QEw@mail.gmail.com>
 <c551319e-6c79-4659-a5fd-55561b1ae0eb@intel.com> <CAEWA0a7ZPk4anW+rk-UXMGRc6QwF_E8D4v-B8Ud5Y0q1W8f4tQ@mail.gmail.com>
 <b56790a6-e08f-4aeb-8de8-3c1ea740ae39@intel.com>
In-Reply-To: <b56790a6-e08f-4aeb-8de8-3c1ea740ae39@intel.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Mon, 17 Aug 2026 09:36:13 -0700
X-Gm-Features: AcwNN1W9tWAvINvu8P326B6D8F_AtNbU20Bk4T-ygpG_pqNLV42bM0VGK-3rTNk
Message-ID: <CANaxB-yiSvvamsnTH4iVTMv+4+2Cdwcj24M9Ee33kR8BV+OdBQ@mail.gmail.com>
Subject: Re: [PATCH 09/10] x86/fpu: Allow restoring signal frames with larger xstate_size
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Andrei Vagin <avagin@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Aug 17, 2026 at 7:23=E2=80=AFAM Chang S. Bae <chang.seok.bae@intel.=
com> wrote:
>
> On 8/14/2026 2:00 PM, Andrei Vagin wrote:
> >
> > That sounds reasonable. I will send this series earlier next week.
>
> FYI, Note this merge-window guideline:
>    https://docs.kernel.org/process/maintainer-tip.html#merge-window
>

Chang, thanks for the reminder. I completely lost track of the kernel
release schedule.

I have already sent a new version of the series, so please take a
look if you have a chance. As for the maintainers, I will resend the
patches after the merge window.

Thanks,
Andrei
