'use client';

import React, { useState } from 'react';
import Image, { ImageProps } from 'next/image';

interface SafeImageProps extends Omit<ImageProps, 'src' | 'onError'> {
    src?: string | null;
    fallbackSrc?: string;
}

export default function SafeImage({
    src,
    fallbackSrc = '/uinssc_delegates.jpg',
    alt = '',
    ...props
}: SafeImageProps) {
    const [imgSrc, setImgSrc] = useState<string>(src || fallbackSrc);

    return (
        <Image
            {...props}
            src={imgSrc || fallbackSrc}
            alt={alt}
            onError={() => {
                if (imgSrc !== fallbackSrc) {
                    setImgSrc(fallbackSrc);
                }
            }}
        />
    );
}
