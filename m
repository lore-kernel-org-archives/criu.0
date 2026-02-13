Received: from mail-pl1-f195.google.com (mail-pl1-f195.google.com [209.85.214.195])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1458231D39F
	for <criu@lists.linux.dev>; Fri, 13 Feb 2026 10:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.195
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770977162; cv=none; b=ggBlXna/U7hw58GVFUd3ooVyYI4fAvV7sLy8YfuFcWm0A+h/O+mSC3ZcW2v+eN+tCPMPRZIvLSLXUMXyEFj8YfmKBGc0r0GqYpqnWt6umD9FWUN3wHXrCAqbuaf6jJZSn+r+c4eEuO5eZscMcUM8MW3jf90as9vBimyuYJbDGIY=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770977162; c=relaxed/simple;
	bh=edg8M7MJB5297vWlukpeK403SsUDlnQg/qzhk7YhDK4=;
	h=Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:
	 References:In-Reply-To; b=fk0pNmseQkLegBnbvv2dtxYiKpDnLZQHIROvGyDNd8upSXgLwMU3B/w9bdViXIBmqhjDcdnBJQe6raPqndVReVSoz9l5VqWm8OkYGyU+ofpCryjJyejo/HiYBAX09ELkFH7H+QAvBBlGDWv+QbTnZdJAQCExyjcoDlHo1GRh6Zw=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=hCOJqjgy; arc=none smtp.client-ip=209.85.214.195
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="hCOJqjgy"
Received: by mail-pl1-f195.google.com with SMTP id d9443c01a7336-2aaf59c4f7cso3676905ad.1
        for <criu@lists.linux.dev>; Fri, 13 Feb 2026 02:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1770977159; x=1771581959; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=S8zPl7C191P/Iwxtu73/R0aO8cdk3qjg4jILtlnXnOs=;
        b=hCOJqjgyFqUmjw/g0rUm7LL+A8Utf6Ovj+MLw7mtyeu4bhkdBckZIBFgdQrH7v0fak
         a3E7FGIk850/ttFdWi61kCZm+z4QGL6C2UrpbF3MP7Oui7ylGjyy8lJUpQ3x4CMC8Qi2
         5L8k4pU4FQYZzRAu9Z1Q3Un+7kgov+Rz1RpWv4XKaBv/RhyFRhD2viSG9P2Nzwod3YS9
         pDCJCiFXOif9h857lo3TZhsp7fa/a/Fct4Td+RFEmqFQRSnCno555NiahdVmCRiuTQqd
         tM8Bl5LlNDABjjBYlDTZ+rx831EP/8yDaR+Ysr5PlHbLsM/BtvmaH2pNiNDnZZ5/nY4n
         sweg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770977159; x=1771581959;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to;
        bh=S8zPl7C191P/Iwxtu73/R0aO8cdk3qjg4jILtlnXnOs=;
        b=Ha6ykfTNcdAeBcTnFWGlIMT89zGq6YVTx8ricsOIg8ThANcSzaubJnByyqny19zajB
         Gs9MnSu0OTsDKlBBCsL51VCxDPUDixaDEll1SOIAdnHXeyplUAn+EM6erNH4nJi97fqH
         JPuZIptfDWMyytpDjZSqE3tBv9MXImSNN6LpdZNdqzzuqYMiWKvKw9Mrg5OFlC1+bw8b
         hVxNBqWtjYhdaVSTop+dQzcvqID7aOJGx2BeGvEaiehPN3R2sgpaRrHPzHvwgtWOidf2
         tDtnXkDSUtYjH9s5oxYVqCK4lEddIWWS3d+cxBOGHkquQjgsFo3uT09rz+bi/hn5JC6K
         bvwQ==
X-Forwarded-Encrypted: i=1; AJvYcCUcESbgKoyijyhnxoRMPQ26p3xeGaXdp6hcqQy18TIiCMpW51XYJusTm+/H0ZXfRxzCmzP5@lists.linux.dev
X-Gm-Message-State: AOJu0YxRajP2CczwEn2qRWRLjMpG1PQOHW0r8VyxjXD7p1SrRsqO1RCR
	j/2JwT3Di+HUvc2WLLJGbCnXsGZ1VClJpLKz7XqekclK3JaX+e9WDuVGvgRzo4eG/8s=
X-Gm-Gg: AZuq6aJzBBQNi6O0yufnkI6BfucWEWo4IsuIyhajdYwnetY6kTXjU55I+pn4ttyRZQt
	gzppNsby4Gc/CcceQWGLhyp2qtdB967uXvjY1dZ2ZTsSov6wzvNbpYovjPfifdJ9Xrii1g//6s0
	2vRNSLjmAVF5JcpO0YAvga5inLQEArN4KepS22go5yMs4DSUJ4qZoh3EqhW3Y8Ew6orZxNj5Str
	uBOLm8iC5E5R+518hcpH8bE8E9+35iRNf7XZ4sz6MPDB1vJMZLha4g3JNmdbhL5MJitqNDnSWRk
	jb8BRwU/KrLT44X/SBYvm3GC+ZBKs9pgxS7z12wDumh+s2QyTlN8PT/TI7hI3vnuW/tEYYeSorv
	hcuQv3zvOChaoLWfEeDdgP9HXnEzYBvYEAs+TldnHHTuMGlIFt7Cz+wm+KfNxACsgvaYWc5la8p
	NXo6+fntwC8hjbKs2jeTv17+a8f5caa90UUzJ49wxMERHIi8tOLHP0cCjy5rg=
X-Received: by 2002:a17:902:e5c3:b0:2aa:eed5:c5aa with SMTP id d9443c01a7336-2ab505f33b1mr12659085ad.57.1770977159199;
        Fri, 13 Feb 2026 02:05:59 -0800 (PST)
Received: from localhost ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2ab2997b3cdsm77417795ad.70.2026.02.13.02.05.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 13 Feb 2026 02:05:58 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 13 Feb 2026 15:35:46 +0530
Message-Id: <DGDR05PJO22F.33BTDW19HI4KM@gmail.com>
Cc: <linux-man@vger.kernel.org>, <criu@lists.linux.dev>, "Andrei Vagin"
 <avagin@gmail.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Miklos Szeredi" <miklos@szeredi.hu>, "Josef
 Bacik" <josef@toxicpanda.com>, "Christian Brauner" <brauner@kernel.org>
Subject: Re: [PATCH v1 07/10] man/man2/statmount.2: Document
 STATMOUNT_{UIDMAP,GIDMAP}
From: "Bhavik Sachdev" <b.sachdev1904@gmail.com>
To: "Alejandro Colomar" <alx@kernel.org>, "Bhavik Sachdev"
 <b.sachdev1904@gmail.com>
X-Mailer: aerc 0.21.0
References: <cover.1770671863.git.b.sachdev1904@gmail.com>
 <fe86edd32cea5b9bf80320fc2ce9b6507a85af1c.1770671863.git.b.sachdev1904@gmail.com> <aYyJMflAWPJu7_EQ@devuan>
In-Reply-To: <aYyJMflAWPJu7_EQ@devuan>

On Wed Feb 11, 2026 at 7:29 PM IST, Alejandro Colomar wrote:
> Hi Bhavik,

Hey Alex!

>
> On 2026-02-10T02:47:40+0530, Bhavik Sachdev wrote:
>> Document the STATMOUNT_{UIDMAP,GIDMAP} flags and the corresponding
>> fields introduced by them. Most of this is based on the commit message
>> provided here [1].
>>=20
>> Link [1]:
>> <https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/comm=
it/?id=3D37c4a9590e1efcae7749682239fc22a330d2d325>
>>=20
>> Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
>> ---
>>  man/man2/statmount.2 | 34 ++++++++++++++++++++++++++++++++++
>>  1 file changed, 34 insertions(+)
>>=20
>> diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
>> index b7acde8f4..4da55eb38 100644
>> --- a/man/man2/statmount.2
>> +++ b/man/man2/statmount.2
>> @@ -56,6 +56,10 @@ .SH SYNOPSIS
>>  .B "    __u32  opt_array;"
>>  .B "    __u32  opt_sec_num;"
>>  .B "    __u32  opt_sec_array;"
>> +.B "    __u32  mnt_uidmap_num;"
>> +.B "    __u32  mnt_uidmap;"
>> +.B "    __u32  mnt_gidmap_num;"
>> +.B "    __u32  mnt_gidmap;"
>>  .B "    char   str[];"
>>  .B };
>>  .EE
>> @@ -120,6 +124,8 @@ .SS The mnt_id_req structure
>>  STATMOUNT_SB_SOURCE	/* Want/got sb_source */
>>  STATMOUNT_OPT_ARRAY	/* Want/got opt_... */
>>  STATMOUNT_OPT_SEC_ARRAY	/* Want/got opt_sec... */
>> +STATMOUNT_MNT_UIDMAP	/* Want/got uidmap... */
>> +STATMOUNT_MNT_GIDMAP	/* Want/got gidmap... */
>>  .TE
>>  .in
>>  .P
>> @@ -299,6 +305,34 @@ .SS The returned information
>>  buffer that contains security options separated by null bytes.
>>  They can be iterated over the help of
>>  .IR smbuf.opt_sec_num .
>> +.TP
>> +.I smbuf.mnt_uidmap_num
>> +The number of uid mappings in case of an idmapped mount.
>> +If STATMOUNT_UIDMAP was not unset and this field is 0,
>
> "If ... was not unset" is confusing.  As far as I can read, the .param
> field is an ORed combination of flags, so usually you set things,
> because otherwise you get 0.
>
> The wording seems to imply that something is set by default and I'd need
> to unset it explicitly.
>
> Am I missing something?
>
> Should this say "If ... was set"?
>

The patch implicitly refers to the smbuf.mask field, which is a ORed
combination of the flags statmount() was actually able to successfully
fill.

So, if smbuf.mask has STATMOUNT_UIDMAP set (i.e the kernel was able to
successfully get the uid mappings of the mount) and smbuf.mnt_uidmap_num
is 0, then the mount is not a idmapped mount.

The patch does a terrible job of explaining this, i will come up with
something better.

>> +the mount is not an idmapped mount.
>> +.TP
>> +.I smbuf.mnt_uidmap
>> +The offset to the location in the
>> +.I smbuf.str
>> +buffer that contains uid mappings as string array separated by null byt=
es.
>> +They can be iterated over with the help of
>> +.IR smbuf.mnt_uidmap_num .
>> +The whole range of uid mappings must be resolvable inthe caller's user
>
> s/inthe/in the/
>
>> +namespace.
>
> I think "the user namespace of the caller" reads better.
>

I agree.

>> +.TP
>> +.I smbuf.mnt_gidmap_num
>> +The number of gid mappings in case of an idmapped mount.
>> +If STATMOUNT_GIDMAP was not unset and this field is 0,
>> +the mount is not an idmapped mount.
>> +.TP
>> +.I smbuf.mnt_gidmap
>> +The offset to the location in the
>> +.I smbuf.str
>> +buffer that contains uid mappings as string array separated by null byt=
es.
>
> What do you mean by 'string array'?  Array is confusing, because it
> doesn't match the C concept of an array, since that would require all
> elements to have the same exact size.
>
> How about 'consecutive null-terminated strings'?

I agree.

>
>

I have taken a look at the rest of your comments as well, I will send
out a revision with the fixes soon!
Thanks for all your help :)

> Cheers,
> Alex
>
>> +They can be iterated over with the help of
>> +.IR smbuf.mnt_gidmap_num .
>> +The whole range of gid mappings must be resolvable in the caller's user
>> +namespace.
>>  .SH RETURN VALUE
>>  On success, zero is returned.
>>  On error, \-1 is returned, and
>> --=20
>> 2.53.0
>>=20
>>=20

