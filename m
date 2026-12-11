Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986345;
	b=1Is9GOviom8KUGdW1/QFcEuGhN/VBbRpfYKDtjr7csIFZ1bfQxSsA0CaHgDvzi7U/2aP
	 U3psxmeOeCc3b0y2ZMEHIZZZ+64PKDGuM+v7cXZmRs6sqnYeZN/ss/pQ8b1GQfHM6pzaM
	 eAmpsw1iEhN8cspcXuMjyMB9TZ678oJby0fg5k3EOvHzsqT/MTiWuv9e4tDFm2/UQWMQG
	 n0D94yAdDTxVyRG8Wb309QiBbAV95nd2AicP6iO6QO/xULdLYmWvWqpMJyI/ICRcDfOR3
	 qiblAz20secrQc8WVO4ygbYEnICrhYDi/y75sxf0C4TC5V5teeuLmI+M91icym6mU9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=mrh+Ry79eWUJ2P/p1Bnk7jbooo8A2W555ZCwx4v30W0=;
	b=le3wesIMy/faKIMQPUr7q3VhEkp1GDbWHe8BxuVWplnbqZiafudqCO4/Tt7PMzPIdpFa
	 CAaaMhWyE/6q2AoH8OPOIDwVfpvpD/XXtDL/jl8B8V5PWBa21DUMUDMFKNtpeQ4SdkZmo
	 qkLJztOGhlkaaajO2elVu1JjnxUxW5QyhXOL2bCcTZz+E4iS+2crrnx68X6cZjJfPn4Ag
	 3IBac0br3gqZUw/UE1mL4ZViBY8jmxiA+QHJpmrY2HYtCuYGX/owMu0VpEZcDi8dsnypk
	 GyJ+tYwLAMFfl682Gqq2c+nK6fje2eOGPI1aHY/VyyD8QiGlwj+rwk6NdCRNQe/RyCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="J/JktHCz";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B5B606A32F
	for <criu@lists.linux.dev>; Fri, 11 Dec 2026 10:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B5B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J/JktHCz
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so9192145e9.1
        for <criu@lists.linux.dev>; Fri, 11 Dec 2026 02:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796986343; x=1797591143; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mrh+Ry79eWUJ2P/p1Bnk7jbooo8A2W555ZCwx4v30W0=;
        b=J/JktHCzVLLKiQUw/2we0IbyszGHfxw6PsWJ01vmAwou/EImGNevTSKGzodZE/5zop
         l+SH+EcakSzLgPTrj6vD/3fCEtASDK4h/7IgFSLSgwYLJEM/tk02Y6XmxiTzkJSIljri
         vi+/0XI+h+DGkf5cwZfxUSsvgH+bPiI4u/kofQhN38NyOQ8bJf8zsvO4P1YpLB+YmXqS
         z1nwHuSfZ/n75DmiMIHKqH/013O2OLCt1la2fyrGv4YKgZFUIfpwSairSMCe6lAA9tWk
         v2A8Oqtt+8SYXJA6aBMH+1R8Z6EKKGP9MnyJxRX+g0sCMmiV+bm9RiJ/oOxPRhuCbPQ0
         Qkfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986343; x=1797591143;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mrh+Ry79eWUJ2P/p1Bnk7jbooo8A2W555ZCwx4v30W0=;
        b=gYXi1WtfB56In2fA+9OV8IyR/4U8l9eUVyifYTZkywPZKWm+7sCRQo/2z/omhdM7LR
         zgcJdsIXQFaqC6JzMhQQyGLBjrzTFa3rP2Cr5Bh39exsgejEUiTYGQoq3ZqI4RiIv8Zu
         0cSsyhm7A78q6PmMsXZ7JLlPtDAlfEGvv214TffNf5p4Rg1kcaPsVZG+iSSpVPJEuNG7
         I7rb664UdfVs+ngoQWkkGENMfP6R1TlUX1dagnqeIHVBNny7F/x6CWVpbkyZYviQ/MtK
         MMozuHbTkzA4HG1qcAPUZw29No8p99siqrsDGS/acQLyXs+83XNXKBeyvXCcWBPIlOih
         l5Dw==
X-Forwarded-Encrypted: i=1; AL+hErGAWemdrSHKG/iDIlgkWVI4JeCREpXAgt6Yg7n6bgVgFxJq5JfemN1F7UV72OL8MdKlwXuw@lists.linux.dev
X-Gm-Message-State: APuU4Z++ZGBki2hETe2M3cFmtdN53GmhxqkTWTH6UEYjvP8CsGSVM7Qh
	1zNwCmJucMls2G3H6TFJ72Oq2uBVzfCSt0NsXhZrLRk0JRZfWhlb5jtl7WgeulRKUwI+
X-Gm-Gg: AZFdTZdgpEz4nIsM+w1sy34mx9aaKvC45ceuzLbcWM2xngT90KGEqeS6Qc8qTj3lDGl
	J03SviI7sDS/IFyV9GAwAI3KL4mBix9LALQBDac0cGR8FythY+8hjzhHhV+pDnR/c2I1DubGAm3
	XFrQJzQkNR7kz/nbqLRDNAWP5+8uNcaU01BCdnsA8iNxVCJaEbq6DFXfLyg8Im1XG+L9hYKqFEu
	1GEE6fKDoCn7hp/4Ar/Ka8B6/f2jgOSozyzvP3z9qa+uNAG7lsQ6G/lBNJtRhgNLrvDJOcwIoOz
	5Qtm06gpo+9FbNYHWDoDfCyNPzVRUtxAPZqR943Ap31UFzjTMUY1UMj1ddIL2WRDQ6dfkA1lWay
	MrIxGg5i8VsyNM7pEC03h3YHNIuMQvO6G9SRZIJdI7qvIuZUBbLLEJp4rSEswQn004MNxiM3pVb
	7XTuWkhj9RA5oNm3TYepKtGLOeMHMbhr/etJAWE0pq7oB/bBVvoAwrGSVAwjh4FrSyPnmBuWbet
	z07+tjri84jL6reCTPHQKknuwFL11dgnepP1kgpVmiBaYbv3UbIkuH8C1TFNNLZ9qlwoKtiA2hw
	uYP23vuCxnwWaJFkunIaSHSuIuXYzOq/xdWhNhd3TIats9goarIztAuUbd/+rMd/wJ849nTLMkE
	wU3ticlwA
X-Received: by 2002:a05:600c:c168:b0:4bc:231e:bfa3 with SMTP id 5b1f17b1804b1-4bc27a1b873mr41666805e9.21.1796986342783;
        Fri, 11 Dec 2026 02:52:22 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm4819185f8f.10.2026.12.11.02.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:52:22 -0800 (PST)
Message-ID: <a87d1424d9dbca5cf586cafb5a24d2ea3003bc2a.camel@amutable.com>
Subject: Re: [PATCH 1/2] proc: restrict access to /proc/<pid>/timers
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Hungyu Lin <dennylin0707@gmail.com>, Christian Brauner
 <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jann Horn <jannh@google.com>,
  Alexey Dobriyan <adobriyan@gmail.com>, Oleg Nesterov <oleg@redhat.com>,
 Thomas Gleixner <tglx@kernel.org>, Jan Kara	 <jack@suse.cz>, Paul Moore
 <paul@paul-moore.com>, Chen Linxuan <me@black-desk.cn>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev
Date: Fri, 11 Dec 2026 11:52:20 +0100
In-Reply-To: <20261210233538.29552-2-dennylin0707@gmail.com>
References: <20261210233538.29552-1-dennylin0707@gmail.com>
	 <20261210233538.29552-2-dennylin0707@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Post: <mailto:criu@lists.linux.dev>
List-Help: <mailto:criu+help@lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:criu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 23:35 +0000, Hungyu Lin wrote:
> /proc/<pid>/timers is mode 0444. For each POSIX timer of the task it
> prints the sigev_value as a raw pointer.
>=20
> glibc passes a pointer to a struct it allocated with malloc() as the
> sigev_value of a SIGEV_THREAD timer. So any user can read heap
> addresses
> of tasks that belong to other users. The heap is also shown in
> /proc/<pid>/maps, but that file can only be read after a ptrace
> access
> check.
>=20
> Commit ba3edf1f770e ("proc: show si_ptr in /proc/<pid>/timers without
> hashing") already asked whether the file should be readable by
> everybody.
>=20
> Make it readable by the owner of the task only.

Hey Hungyu,

>=20
> Fixes: 57b8015e07a7 ("posix-timers: Show sigevent info in proc file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>

Please CC criu@lists.linux.dev lists too, if CONFIG_CHECKPOINT_RESTORE
uAPIs are affected, because changes like this can break things.
Especially, if you also want to land it to stable ;-)

On my side, I did a quick verification that:
./test/zdtm.py run -t zdtm/static/timers --user -f h --rootless

still works for me with this applied. So:

Tested-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/proc/base.c | 2 +-
> =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/fs/proc/base.c b/fs/proc/base.c
> index dc3c58478116..91cf64730b15 100644
> --- a/fs/proc/base.c
> +++ b/fs/proc/base.c
> @@ -3555,7 +3555,7 @@ static const struct pid_entry tgid_base_stuff[]
> =3D {
> =C2=A0	REG("setgroups",=C2=A0 S_IRUGO|S_IWUSR,
> proc_setgroups_operations),
> =C2=A0#endif
> =C2=A0#if defined(CONFIG_CHECKPOINT_RESTORE) &&
> defined(CONFIG_POSIX_TIMERS)
> -	REG("timers",	=C2=A0 S_IRUGO, proc_timers_operations),
> +	REG("timers",	=C2=A0 S_IRUSR, proc_timers_operations),
> =C2=A0#endif
> =C2=A0	REG("timerslack_ns", S_IRUGO|S_IWUGO,
> proc_pid_set_timerslack_ns_operations),
> =C2=A0#ifdef CONFIG_LIVEPATCH
