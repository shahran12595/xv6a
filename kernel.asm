
kernel:     file format elf32-i386


Disassembly of section .text:

80100000 <multiboot_header>:
80100000:	02 b0 ad 1b 00 00    	add    0x1bad(%eax),%dh
80100006:	00 00                	add    %al,(%eax)
80100008:	fe 4f 52             	decb   0x52(%edi)
8010000b:	e4                   	.byte 0xe4

8010000c <entry>:

# Entering xv6 on boot processor, with paging off.
.globl entry
entry:
  # Turn on page size extension for 4Mbyte pages
  movl    %cr4, %eax
8010000c:	0f 20 e0             	mov    %cr4,%eax
  orl     $(CR4_PSE), %eax
8010000f:	83 c8 10             	or     $0x10,%eax
  movl    %eax, %cr4
80100012:	0f 22 e0             	mov    %eax,%cr4
  # Set page directory
  movl    $(V2P_WO(entrypgdir)), %eax
80100015:	b8 00 90 10 00       	mov    $0x109000,%eax
  movl    %eax, %cr3
8010001a:	0f 22 d8             	mov    %eax,%cr3
  # Turn on paging.
  movl    %cr0, %eax
8010001d:	0f 20 c0             	mov    %cr0,%eax
  orl     $(CR0_PG|CR0_WP), %eax
80100020:	0d 00 00 01 80       	or     $0x80010000,%eax
  movl    %eax, %cr0
80100025:	0f 22 c0             	mov    %eax,%cr0

  # Set up the stack pointer.
  movl $(stack + KSTACKSIZE), %esp
80100028:	bc f0 54 11 80       	mov    $0x801154f0,%esp

  # Jump to main(), and switch to executing at
  # high addresses. The indirect call is needed because
  # the assembler produces a PC-relative instruction
  # for a direct jump.
  mov $main, %eax
8010002d:	b8 d0 32 10 80       	mov    $0x801032d0,%eax
  jmp *%eax
80100032:	ff e0                	jmp    *%eax
80100034:	66 90                	xchg   %ax,%ax
80100036:	66 90                	xchg   %ax,%ax
80100038:	66 90                	xchg   %ax,%ax
8010003a:	66 90                	xchg   %ax,%ax
8010003c:	66 90                	xchg   %ax,%ax
8010003e:	66 90                	xchg   %ax,%ax

80100040 <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
80100040:	55                   	push   %ebp
80100041:	89 e5                	mov    %esp,%ebp
80100043:	53                   	push   %ebx

//PAGEBREAK!
  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
  bcache.head.next = &bcache.head;
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
80100044:	bb 54 a5 10 80       	mov    $0x8010a554,%ebx
{
80100049:	83 ec 0c             	sub    $0xc,%esp
  initlock(&bcache.lock, "bcache");
8010004c:	68 40 75 10 80       	push   $0x80107540
80100051:	68 20 a5 10 80       	push   $0x8010a520
80100056:	e8 65 46 00 00       	call   801046c0 <initlock>
  bcache.head.next = &bcache.head;
8010005b:	83 c4 10             	add    $0x10,%esp
8010005e:	b8 1c ec 10 80       	mov    $0x8010ec1c,%eax
  bcache.head.prev = &bcache.head;
80100063:	c7 05 6c ec 10 80 1c 	movl   $0x8010ec1c,0x8010ec6c
8010006a:	ec 10 80 
  bcache.head.next = &bcache.head;
8010006d:	c7 05 70 ec 10 80 1c 	movl   $0x8010ec1c,0x8010ec70
80100074:	ec 10 80 
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
80100077:	eb 0d                	jmp    80100086 <binit+0x46>
80100079:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80100080:	81 c3 5c 02 00 00    	add    $0x25c,%ebx
    b->next = bcache.head.next;
80100086:	89 43 54             	mov    %eax,0x54(%ebx)
    b->prev = &bcache.head;
    initsleeplock(&b->lock, "buffer");
80100089:	83 ec 08             	sub    $0x8,%esp
8010008c:	8d 43 0c             	lea    0xc(%ebx),%eax
    b->prev = &bcache.head;
8010008f:	c7 43 50 1c ec 10 80 	movl   $0x8010ec1c,0x50(%ebx)
    initsleeplock(&b->lock, "buffer");
80100096:	68 47 75 10 80       	push   $0x80107547
8010009b:	50                   	push   %eax
8010009c:	e8 df 44 00 00       	call   80104580 <initsleeplock>
    bcache.head.next->prev = b;
801000a1:	a1 70 ec 10 80       	mov    0x8010ec70,%eax
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
801000a6:	83 c4 10             	add    $0x10,%esp
    bcache.head.next->prev = b;
801000a9:	89 58 50             	mov    %ebx,0x50(%eax)
    bcache.head.next = b;
801000ac:	89 d8                	mov    %ebx,%eax
801000ae:	89 1d 70 ec 10 80    	mov    %ebx,0x8010ec70
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
801000b4:	81 fb c0 e9 10 80    	cmp    $0x8010e9c0,%ebx
801000ba:	75 c4                	jne    80100080 <binit+0x40>
  }
}
801000bc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801000bf:	c9                   	leave
801000c0:	c3                   	ret
801000c1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
801000c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801000cf:	00 

801000d0 <bread>:
}

// Return a locked buf with the contents of the indicated block.
struct buf*
bread(uint dev, uint blockno)
{
801000d0:	55                   	push   %ebp
801000d1:	89 e5                	mov    %esp,%ebp
801000d3:	57                   	push   %edi
801000d4:	56                   	push   %esi
801000d5:	53                   	push   %ebx
801000d6:	83 ec 18             	sub    $0x18,%esp
801000d9:	8b 75 08             	mov    0x8(%ebp),%esi
801000dc:	8b 7d 0c             	mov    0xc(%ebp),%edi
  acquire(&bcache.lock);
801000df:	68 20 a5 10 80       	push   $0x8010a520
801000e4:	e8 f7 47 00 00       	call   801048e0 <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
801000e9:	8b 1d 70 ec 10 80    	mov    0x8010ec70,%ebx
801000ef:	83 c4 10             	add    $0x10,%esp
801000f2:	81 fb 1c ec 10 80    	cmp    $0x8010ec1c,%ebx
801000f8:	75 11                	jne    8010010b <bread+0x3b>
801000fa:	eb 24                	jmp    80100120 <bread+0x50>
801000fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80100100:	8b 5b 54             	mov    0x54(%ebx),%ebx
80100103:	81 fb 1c ec 10 80    	cmp    $0x8010ec1c,%ebx
80100109:	74 15                	je     80100120 <bread+0x50>
    if(b->dev == dev && b->blockno == blockno){
8010010b:	3b 73 04             	cmp    0x4(%ebx),%esi
8010010e:	75 f0                	jne    80100100 <bread+0x30>
80100110:	3b 7b 08             	cmp    0x8(%ebx),%edi
80100113:	75 eb                	jne    80100100 <bread+0x30>
      b->refcnt++;
80100115:	83 43 4c 01          	addl   $0x1,0x4c(%ebx)
      release(&bcache.lock);
80100119:	eb 4f                	jmp    8010016a <bread+0x9a>
8010011b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
80100120:	8b 1d 6c ec 10 80    	mov    0x8010ec6c,%ebx
80100126:	81 fb 1c ec 10 80    	cmp    $0x8010ec1c,%ebx
8010012c:	75 1d                	jne    8010014b <bread+0x7b>
8010012e:	eb 7e                	jmp    801001ae <bread+0xde>
80100130:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100137:	00 
80100138:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010013f:	00 
80100140:	8b 5b 50             	mov    0x50(%ebx),%ebx
80100143:	81 fb 1c ec 10 80    	cmp    $0x8010ec1c,%ebx
80100149:	74 63                	je     801001ae <bread+0xde>
    if(b->refcnt == 0 && (b->flags & B_DIRTY) == 0) {
8010014b:	8b 43 4c             	mov    0x4c(%ebx),%eax
8010014e:	85 c0                	test   %eax,%eax
80100150:	75 ee                	jne    80100140 <bread+0x70>
80100152:	f6 03 04             	testb  $0x4,(%ebx)
80100155:	75 e9                	jne    80100140 <bread+0x70>
      b->dev = dev;
80100157:	89 73 04             	mov    %esi,0x4(%ebx)
      b->blockno = blockno;
8010015a:	89 7b 08             	mov    %edi,0x8(%ebx)
      b->flags = 0;
8010015d:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
      b->refcnt = 1;
80100163:	c7 43 4c 01 00 00 00 	movl   $0x1,0x4c(%ebx)
      release(&bcache.lock);
8010016a:	83 ec 0c             	sub    $0xc,%esp
8010016d:	68 20 a5 10 80       	push   $0x8010a520
80100172:	e8 09 47 00 00       	call   80104880 <release>
      acquiresleep(&b->lock);
80100177:	8d 43 0c             	lea    0xc(%ebx),%eax
8010017a:	89 04 24             	mov    %eax,(%esp)
8010017d:	e8 3e 44 00 00       	call   801045c0 <acquiresleep>
      return b;
80100182:	83 c4 10             	add    $0x10,%esp
  struct buf *b;

  b = bget(dev, blockno);
  if((b->flags & B_VALID) == 0) {
80100185:	f6 03 02             	testb  $0x2,(%ebx)
80100188:	74 0e                	je     80100198 <bread+0xc8>
    iderw(b);
  }
  return b;
}
8010018a:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010018d:	89 d8                	mov    %ebx,%eax
8010018f:	5b                   	pop    %ebx
80100190:	5e                   	pop    %esi
80100191:	5f                   	pop    %edi
80100192:	5d                   	pop    %ebp
80100193:	c3                   	ret
80100194:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    iderw(b);
80100198:	83 ec 0c             	sub    $0xc,%esp
8010019b:	53                   	push   %ebx
8010019c:	e8 0f 23 00 00       	call   801024b0 <iderw>
801001a1:	83 c4 10             	add    $0x10,%esp
}
801001a4:	8d 65 f4             	lea    -0xc(%ebp),%esp
801001a7:	89 d8                	mov    %ebx,%eax
801001a9:	5b                   	pop    %ebx
801001aa:	5e                   	pop    %esi
801001ab:	5f                   	pop    %edi
801001ac:	5d                   	pop    %ebp
801001ad:	c3                   	ret
  panic("bget: no buffers");
801001ae:	83 ec 0c             	sub    $0xc,%esp
801001b1:	68 4e 75 10 80       	push   $0x8010754e
801001b6:	e8 e5 01 00 00       	call   801003a0 <panic>
801001bb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

801001c0 <bwrite>:

// Write b's contents to disk.  Must be locked.
void
bwrite(struct buf *b)
{
801001c0:	55                   	push   %ebp
801001c1:	89 e5                	mov    %esp,%ebp
801001c3:	53                   	push   %ebx
801001c4:	83 ec 10             	sub    $0x10,%esp
801001c7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(!holdingsleep(&b->lock))
801001ca:	8d 43 0c             	lea    0xc(%ebx),%eax
801001cd:	50                   	push   %eax
801001ce:	e8 8d 44 00 00       	call   80104660 <holdingsleep>
801001d3:	83 c4 10             	add    $0x10,%esp
801001d6:	85 c0                	test   %eax,%eax
801001d8:	74 0f                	je     801001e9 <bwrite+0x29>
    panic("bwrite");
  b->flags |= B_DIRTY;
801001da:	83 0b 04             	orl    $0x4,(%ebx)
  iderw(b);
801001dd:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
801001e0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801001e3:	c9                   	leave
  iderw(b);
801001e4:	e9 c7 22 00 00       	jmp    801024b0 <iderw>
    panic("bwrite");
801001e9:	83 ec 0c             	sub    $0xc,%esp
801001ec:	68 5f 75 10 80       	push   $0x8010755f
801001f1:	e8 aa 01 00 00       	call   801003a0 <panic>
801001f6:	66 90                	xchg   %ax,%ax
801001f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801001ff:	00 

80100200 <brelse>:

// Release a locked buffer.
// Move to the head of the MRU list.
void
brelse(struct buf *b)
{
80100200:	55                   	push   %ebp
80100201:	89 e5                	mov    %esp,%ebp
80100203:	56                   	push   %esi
80100204:	53                   	push   %ebx
80100205:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(!holdingsleep(&b->lock))
80100208:	8d 73 0c             	lea    0xc(%ebx),%esi
8010020b:	83 ec 0c             	sub    $0xc,%esp
8010020e:	56                   	push   %esi
8010020f:	e8 4c 44 00 00       	call   80104660 <holdingsleep>
80100214:	83 c4 10             	add    $0x10,%esp
80100217:	85 c0                	test   %eax,%eax
80100219:	74 63                	je     8010027e <brelse+0x7e>
    panic("brelse");

  releasesleep(&b->lock);
8010021b:	83 ec 0c             	sub    $0xc,%esp
8010021e:	56                   	push   %esi
8010021f:	e8 fc 43 00 00       	call   80104620 <releasesleep>

  acquire(&bcache.lock);
80100224:	c7 04 24 20 a5 10 80 	movl   $0x8010a520,(%esp)
8010022b:	e8 b0 46 00 00       	call   801048e0 <acquire>
  b->refcnt--;
80100230:	8b 43 4c             	mov    0x4c(%ebx),%eax
  if (b->refcnt == 0) {
80100233:	83 c4 10             	add    $0x10,%esp
  b->refcnt--;
80100236:	83 e8 01             	sub    $0x1,%eax
80100239:	89 43 4c             	mov    %eax,0x4c(%ebx)
  if (b->refcnt == 0) {
8010023c:	85 c0                	test   %eax,%eax
8010023e:	75 2c                	jne    8010026c <brelse+0x6c>
    // no one is waiting for it.
    b->next->prev = b->prev;
80100240:	8b 53 54             	mov    0x54(%ebx),%edx
80100243:	8b 43 50             	mov    0x50(%ebx),%eax
80100246:	89 42 50             	mov    %eax,0x50(%edx)
    b->prev->next = b->next;
80100249:	8b 53 54             	mov    0x54(%ebx),%edx
8010024c:	89 50 54             	mov    %edx,0x54(%eax)
    b->next = bcache.head.next;
8010024f:	a1 70 ec 10 80       	mov    0x8010ec70,%eax
    b->prev = &bcache.head;
80100254:	c7 43 50 1c ec 10 80 	movl   $0x8010ec1c,0x50(%ebx)
    b->next = bcache.head.next;
8010025b:	89 43 54             	mov    %eax,0x54(%ebx)
    bcache.head.next->prev = b;
8010025e:	a1 70 ec 10 80       	mov    0x8010ec70,%eax
80100263:	89 58 50             	mov    %ebx,0x50(%eax)
    bcache.head.next = b;
80100266:	89 1d 70 ec 10 80    	mov    %ebx,0x8010ec70
  }
  
  release(&bcache.lock);
8010026c:	c7 45 08 20 a5 10 80 	movl   $0x8010a520,0x8(%ebp)
}
80100273:	8d 65 f8             	lea    -0x8(%ebp),%esp
80100276:	5b                   	pop    %ebx
80100277:	5e                   	pop    %esi
80100278:	5d                   	pop    %ebp
  release(&bcache.lock);
80100279:	e9 02 46 00 00       	jmp    80104880 <release>
    panic("brelse");
8010027e:	83 ec 0c             	sub    $0xc,%esp
80100281:	68 66 75 10 80       	push   $0x80107566
80100286:	e8 15 01 00 00       	call   801003a0 <panic>
8010028b:	66 90                	xchg   %ax,%ax
8010028d:	66 90                	xchg   %ax,%ax
8010028f:	66 90                	xchg   %ax,%ax
80100291:	66 90                	xchg   %ax,%ax
80100293:	66 90                	xchg   %ax,%ax
80100295:	66 90                	xchg   %ax,%ax
80100297:	66 90                	xchg   %ax,%ax
80100299:	66 90                	xchg   %ax,%ax
8010029b:	66 90                	xchg   %ax,%ax
8010029d:	66 90                	xchg   %ax,%ax
8010029f:	90                   	nop

801002a0 <consoleread>:
  }
}

int
consoleread(struct inode *ip, char *dst, int n)
{
801002a0:	55                   	push   %ebp
801002a1:	89 e5                	mov    %esp,%ebp
801002a3:	57                   	push   %edi
801002a4:	56                   	push   %esi
801002a5:	53                   	push   %ebx
801002a6:	83 ec 18             	sub    $0x18,%esp
801002a9:	8b 5d 10             	mov    0x10(%ebp),%ebx
801002ac:	8b 75 0c             	mov    0xc(%ebp),%esi
  uint target;
  int c;

  iunlock(ip);
801002af:	ff 75 08             	push   0x8(%ebp)
  target = n;
801002b2:	89 df                	mov    %ebx,%edi
  iunlock(ip);
801002b4:	e8 87 17 00 00       	call   80101a40 <iunlock>
  acquire(&cons.lock);
801002b9:	c7 04 24 20 ef 10 80 	movl   $0x8010ef20,(%esp)
801002c0:	e8 1b 46 00 00       	call   801048e0 <acquire>
  while(n > 0){
801002c5:	83 c4 10             	add    $0x10,%esp
801002c8:	85 db                	test   %ebx,%ebx
801002ca:	0f 8e 94 00 00 00    	jle    80100364 <consoleread+0xc4>
    while(input.r == input.w){
801002d0:	a1 00 ef 10 80       	mov    0x8010ef00,%eax
801002d5:	39 05 04 ef 10 80    	cmp    %eax,0x8010ef04
801002db:	74 25                	je     80100302 <consoleread+0x62>
801002dd:	eb 59                	jmp    80100338 <consoleread+0x98>
801002df:	90                   	nop
      if(myproc()->killed){
        release(&cons.lock);
        ilock(ip);
        return -1;
      }
      sleep(&input.r, &cons.lock);
801002e0:	83 ec 08             	sub    $0x8,%esp
801002e3:	68 20 ef 10 80       	push   $0x8010ef20
801002e8:	68 00 ef 10 80       	push   $0x8010ef00
801002ed:	e8 1e 40 00 00       	call   80104310 <sleep>
    while(input.r == input.w){
801002f2:	a1 00 ef 10 80       	mov    0x8010ef00,%eax
801002f7:	83 c4 10             	add    $0x10,%esp
801002fa:	3b 05 04 ef 10 80    	cmp    0x8010ef04,%eax
80100300:	75 36                	jne    80100338 <consoleread+0x98>
      if(myproc()->killed){
80100302:	e8 19 39 00 00       	call   80103c20 <myproc>
80100307:	8b 48 24             	mov    0x24(%eax),%ecx
8010030a:	85 c9                	test   %ecx,%ecx
8010030c:	74 d2                	je     801002e0 <consoleread+0x40>
        release(&cons.lock);
8010030e:	83 ec 0c             	sub    $0xc,%esp
80100311:	68 20 ef 10 80       	push   $0x8010ef20
80100316:	e8 65 45 00 00       	call   80104880 <release>
        ilock(ip);
8010031b:	5a                   	pop    %edx
8010031c:	ff 75 08             	push   0x8(%ebp)
8010031f:	e8 1c 16 00 00       	call   80101940 <ilock>
        return -1;
80100324:	83 c4 10             	add    $0x10,%esp
  }
  release(&cons.lock);
  ilock(ip);

  return target - n;
}
80100327:	8d 65 f4             	lea    -0xc(%ebp),%esp
        return -1;
8010032a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
8010032f:	5b                   	pop    %ebx
80100330:	5e                   	pop    %esi
80100331:	5f                   	pop    %edi
80100332:	5d                   	pop    %ebp
80100333:	c3                   	ret
80100334:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    c = input.buf[input.r++ % INPUT_BUF];
80100338:	8d 50 01             	lea    0x1(%eax),%edx
8010033b:	89 15 00 ef 10 80    	mov    %edx,0x8010ef00
80100341:	89 c2                	mov    %eax,%edx
80100343:	83 e2 7f             	and    $0x7f,%edx
80100346:	0f be 8a 80 ee 10 80 	movsbl -0x7fef1180(%edx),%ecx
    if(c == C('D')){  // EOF
8010034d:	80 f9 04             	cmp    $0x4,%cl
80100350:	74 37                	je     80100389 <consoleread+0xe9>
    *dst++ = c;
80100352:	83 c6 01             	add    $0x1,%esi
    --n;
80100355:	83 eb 01             	sub    $0x1,%ebx
    *dst++ = c;
80100358:	88 4e ff             	mov    %cl,-0x1(%esi)
    if(c == '\n')
8010035b:	83 f9 0a             	cmp    $0xa,%ecx
8010035e:	0f 85 64 ff ff ff    	jne    801002c8 <consoleread+0x28>
  release(&cons.lock);
80100364:	83 ec 0c             	sub    $0xc,%esp
80100367:	68 20 ef 10 80       	push   $0x8010ef20
8010036c:	e8 0f 45 00 00       	call   80104880 <release>
  ilock(ip);
80100371:	58                   	pop    %eax
80100372:	ff 75 08             	push   0x8(%ebp)
80100375:	e8 c6 15 00 00       	call   80101940 <ilock>
  return target - n;
8010037a:	89 f8                	mov    %edi,%eax
8010037c:	83 c4 10             	add    $0x10,%esp
}
8010037f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return target - n;
80100382:	29 d8                	sub    %ebx,%eax
}
80100384:	5b                   	pop    %ebx
80100385:	5e                   	pop    %esi
80100386:	5f                   	pop    %edi
80100387:	5d                   	pop    %ebp
80100388:	c3                   	ret
      if(n < target){
80100389:	39 fb                	cmp    %edi,%ebx
8010038b:	73 d7                	jae    80100364 <consoleread+0xc4>
        input.r--;
8010038d:	a3 00 ef 10 80       	mov    %eax,0x8010ef00
80100392:	eb d0                	jmp    80100364 <consoleread+0xc4>
80100394:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80100398:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010039f:	00 

801003a0 <panic>:
{
801003a0:	55                   	push   %ebp
801003a1:	89 e5                	mov    %esp,%ebp
801003a3:	53                   	push   %ebx
801003a4:	83 ec 34             	sub    $0x34,%esp
}

static inline void
cli(void)
{
  asm volatile("cli");
801003a7:	fa                   	cli
  cons.locking = 0;
801003a8:	c7 05 54 ef 10 80 00 	movl   $0x0,0x8010ef54
801003af:	00 00 00 
  getcallerpcs(&s, pcs);
801003b2:	8d 5d d0             	lea    -0x30(%ebp),%ebx
  cprintf("lapicid %d: panic: ", lapicid());
801003b5:	e8 46 27 00 00       	call   80102b00 <lapicid>
801003ba:	83 ec 08             	sub    $0x8,%esp
801003bd:	50                   	push   %eax
801003be:	68 6d 75 10 80       	push   $0x8010756d
801003c3:	e8 08 03 00 00       	call   801006d0 <cprintf>
  cprintf(s);
801003c8:	58                   	pop    %eax
801003c9:	ff 75 08             	push   0x8(%ebp)
801003cc:	e8 ff 02 00 00       	call   801006d0 <cprintf>
  cprintf("\n");
801003d1:	c7 04 24 f3 79 10 80 	movl   $0x801079f3,(%esp)
801003d8:	e8 f3 02 00 00       	call   801006d0 <cprintf>
  getcallerpcs(&s, pcs);
801003dd:	8d 45 08             	lea    0x8(%ebp),%eax
801003e0:	5a                   	pop    %edx
801003e1:	59                   	pop    %ecx
801003e2:	53                   	push   %ebx
801003e3:	50                   	push   %eax
801003e4:	e8 f7 42 00 00       	call   801046e0 <getcallerpcs>
  for(i=0; i<10; i++)
801003e9:	83 c4 10             	add    $0x10,%esp
801003ec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    cprintf(" %p", pcs[i]);
801003f0:	83 ec 08             	sub    $0x8,%esp
801003f3:	ff 33                	push   (%ebx)
  for(i=0; i<10; i++)
801003f5:	83 c3 04             	add    $0x4,%ebx
    cprintf(" %p", pcs[i]);
801003f8:	68 81 75 10 80       	push   $0x80107581
801003fd:	e8 ce 02 00 00       	call   801006d0 <cprintf>
  for(i=0; i<10; i++)
80100402:	8d 45 f8             	lea    -0x8(%ebp),%eax
80100405:	83 c4 10             	add    $0x10,%esp
80100408:	39 c3                	cmp    %eax,%ebx
8010040a:	75 e4                	jne    801003f0 <panic+0x50>
  panicked = 1; // freeze other CPU
8010040c:	c7 05 58 ef 10 80 01 	movl   $0x1,0x8010ef58
80100413:	00 00 00 
  for(;;)
80100416:	eb fe                	jmp    80100416 <panic+0x76>
80100418:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010041f:	00 

80100420 <consputc.part.0>:
consputc(int c)
80100420:	55                   	push   %ebp
80100421:	89 e5                	mov    %esp,%ebp
80100423:	57                   	push   %edi
80100424:	56                   	push   %esi
80100425:	53                   	push   %ebx
80100426:	83 ec 0c             	sub    $0xc,%esp
  if(c == BACKSPACE){
80100429:	3d 00 01 00 00       	cmp    $0x100,%eax
8010042e:	0f 84 cc 00 00 00    	je     80100500 <consputc.part.0+0xe0>
    uartputc(c);
80100434:	83 ec 0c             	sub    $0xc,%esp
80100437:	89 c3                	mov    %eax,%ebx
80100439:	50                   	push   %eax
8010043a:	e8 61 5c 00 00       	call   801060a0 <uartputc>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
8010043f:	b8 0e 00 00 00       	mov    $0xe,%eax
80100444:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100449:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
8010044a:	ba d5 03 00 00       	mov    $0x3d5,%edx
8010044f:	ec                   	in     (%dx),%al
  pos = inb(CRTPORT+1) << 8;
80100450:	0f b6 c8             	movzbl %al,%ecx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100453:	ba d4 03 00 00       	mov    $0x3d4,%edx
80100458:	b8 0f 00 00 00       	mov    $0xf,%eax
8010045d:	c1 e1 08             	shl    $0x8,%ecx
80100460:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80100461:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100466:	ec                   	in     (%dx),%al
  pos |= inb(CRTPORT+1);
80100467:	0f b6 c0             	movzbl %al,%eax
  if(c == '\n')
8010046a:	83 c4 10             	add    $0x10,%esp
  pos |= inb(CRTPORT+1);
8010046d:	09 c8                	or     %ecx,%eax
  if(c == '\n')
8010046f:	83 fb 0a             	cmp    $0xa,%ebx
80100472:	75 74                	jne    801004e8 <consputc.part.0+0xc8>
    pos += 80 - pos%80;
80100474:	ba cd cc cc cc       	mov    $0xcccccccd,%edx
80100479:	f7 e2                	mul    %edx
8010047b:	c1 ea 06             	shr    $0x6,%edx
8010047e:	8d 04 92             	lea    (%edx,%edx,4),%eax
80100481:	c1 e0 04             	shl    $0x4,%eax
80100484:	8d 78 50             	lea    0x50(%eax),%edi
  if(pos < 0 || pos > 25*80)
80100487:	81 ff d0 07 00 00    	cmp    $0x7d0,%edi
8010048d:	0f 8f 23 01 00 00    	jg     801005b6 <consputc.part.0+0x196>
  if((pos/80) >= 24){  // Scroll up.
80100493:	81 ff 7f 07 00 00    	cmp    $0x77f,%edi
80100499:	0f 8f c1 00 00 00    	jg     80100560 <consputc.part.0+0x140>
  outb(CRTPORT+1, pos>>8);
8010049f:	89 f8                	mov    %edi,%eax
  outb(CRTPORT+1, pos);
801004a1:	89 fb                	mov    %edi,%ebx
  crt[pos] = ' ' | 0x0700;
801004a3:	8d bc 3f 00 80 0b 80 	lea    -0x7ff48000(%edi,%edi,1),%edi
  outb(CRTPORT+1, pos>>8);
801004aa:	0f b6 f4             	movzbl %ah,%esi
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801004ad:	b8 0e 00 00 00       	mov    $0xe,%eax
801004b2:	ba d4 03 00 00       	mov    $0x3d4,%edx
801004b7:	ee                   	out    %al,(%dx)
801004b8:	ba d5 03 00 00       	mov    $0x3d5,%edx
801004bd:	89 f0                	mov    %esi,%eax
801004bf:	ee                   	out    %al,(%dx)
801004c0:	b8 0f 00 00 00       	mov    $0xf,%eax
801004c5:	ba d4 03 00 00       	mov    $0x3d4,%edx
801004ca:	ee                   	out    %al,(%dx)
801004cb:	ba d5 03 00 00       	mov    $0x3d5,%edx
801004d0:	89 d8                	mov    %ebx,%eax
801004d2:	ee                   	out    %al,(%dx)
  crt[pos] = ' ' | 0x0700;
801004d3:	b8 20 07 00 00       	mov    $0x720,%eax
801004d8:	66 89 07             	mov    %ax,(%edi)
}
801004db:	8d 65 f4             	lea    -0xc(%ebp),%esp
801004de:	5b                   	pop    %ebx
801004df:	5e                   	pop    %esi
801004e0:	5f                   	pop    %edi
801004e1:	5d                   	pop    %ebp
801004e2:	c3                   	ret
801004e3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    crt[pos++] = (c&0xff) | 0x0700;  // black on white
801004e8:	0f b6 db             	movzbl %bl,%ebx
801004eb:	8d 78 01             	lea    0x1(%eax),%edi
801004ee:	80 cf 07             	or     $0x7,%bh
801004f1:	66 89 9c 00 00 80 0b 	mov    %bx,-0x7ff48000(%eax,%eax,1)
801004f8:	80 
801004f9:	eb 8c                	jmp    80100487 <consputc.part.0+0x67>
801004fb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    uartputc('\b'); uartputc(' '); uartputc('\b');
80100500:	83 ec 0c             	sub    $0xc,%esp
80100503:	6a 08                	push   $0x8
80100505:	e8 96 5b 00 00       	call   801060a0 <uartputc>
8010050a:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
80100511:	e8 8a 5b 00 00       	call   801060a0 <uartputc>
80100516:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
8010051d:	e8 7e 5b 00 00       	call   801060a0 <uartputc>
80100522:	b8 0e 00 00 00       	mov    $0xe,%eax
80100527:	ba d4 03 00 00       	mov    $0x3d4,%edx
8010052c:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
8010052d:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100532:	ec                   	in     (%dx),%al
  pos = inb(CRTPORT+1) << 8;
80100533:	0f b6 d8             	movzbl %al,%ebx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100536:	ba d4 03 00 00       	mov    $0x3d4,%edx
8010053b:	b8 0f 00 00 00       	mov    $0xf,%eax
80100540:	c1 e3 08             	shl    $0x8,%ebx
80100543:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80100544:	ba d5 03 00 00       	mov    $0x3d5,%edx
80100549:	ec                   	in     (%dx),%al
  pos |= inb(CRTPORT+1);
8010054a:	0f b6 c8             	movzbl %al,%ecx
    if(pos > 0) --pos;
8010054d:	83 c4 10             	add    $0x10,%esp
80100550:	09 d9                	or     %ebx,%ecx
80100552:	74 54                	je     801005a8 <consputc.part.0+0x188>
80100554:	8d 79 ff             	lea    -0x1(%ecx),%edi
80100557:	e9 2b ff ff ff       	jmp    80100487 <consputc.part.0+0x67>
8010055c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    memmove(crt, crt+80, sizeof(crt[0])*23*80);
80100560:	83 ec 04             	sub    $0x4,%esp
    pos -= 80;
80100563:	8d 5f b0             	lea    -0x50(%edi),%ebx
    memset(crt+pos, 0, sizeof(crt[0])*(24*80 - pos));
80100566:	8d bc 3f 60 7f 0b 80 	lea    -0x7ff480a0(%edi,%edi,1),%edi
  outb(CRTPORT+1, pos);
8010056d:	be 07 00 00 00       	mov    $0x7,%esi
    memmove(crt, crt+80, sizeof(crt[0])*23*80);
80100572:	68 60 0e 00 00       	push   $0xe60
80100577:	68 a0 80 0b 80       	push   $0x800b80a0
8010057c:	68 00 80 0b 80       	push   $0x800b8000
80100581:	e8 0a 45 00 00       	call   80104a90 <memmove>
    memset(crt+pos, 0, sizeof(crt[0])*(24*80 - pos));
80100586:	b8 80 07 00 00       	mov    $0x780,%eax
8010058b:	83 c4 0c             	add    $0xc,%esp
8010058e:	29 d8                	sub    %ebx,%eax
80100590:	01 c0                	add    %eax,%eax
80100592:	50                   	push   %eax
80100593:	6a 00                	push   $0x0
80100595:	57                   	push   %edi
80100596:	e8 65 44 00 00       	call   80104a00 <memset>
  outb(CRTPORT+1, pos);
8010059b:	83 c4 10             	add    $0x10,%esp
8010059e:	e9 0a ff ff ff       	jmp    801004ad <consputc.part.0+0x8d>
801005a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
801005a8:	bf 00 80 0b 80       	mov    $0x800b8000,%edi
801005ad:	31 db                	xor    %ebx,%ebx
801005af:	31 f6                	xor    %esi,%esi
801005b1:	e9 f7 fe ff ff       	jmp    801004ad <consputc.part.0+0x8d>
    panic("pos under/overflow");
801005b6:	83 ec 0c             	sub    $0xc,%esp
801005b9:	68 85 75 10 80       	push   $0x80107585
801005be:	e8 dd fd ff ff       	call   801003a0 <panic>
801005c3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
801005c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801005cf:	00 

801005d0 <consolewrite>:

int
consolewrite(struct inode *ip, char *buf, int n)
{
801005d0:	55                   	push   %ebp
801005d1:	89 e5                	mov    %esp,%ebp
801005d3:	57                   	push   %edi
801005d4:	56                   	push   %esi
801005d5:	53                   	push   %ebx
801005d6:	83 ec 18             	sub    $0x18,%esp
801005d9:	8b 75 10             	mov    0x10(%ebp),%esi
  int i;

  iunlock(ip);
801005dc:	ff 75 08             	push   0x8(%ebp)
801005df:	e8 5c 14 00 00       	call   80101a40 <iunlock>
  acquire(&cons.lock);
801005e4:	c7 04 24 20 ef 10 80 	movl   $0x8010ef20,(%esp)
801005eb:	e8 f0 42 00 00       	call   801048e0 <acquire>
  for(i = 0; i < n; i++)
801005f0:	83 c4 10             	add    $0x10,%esp
801005f3:	85 f6                	test   %esi,%esi
801005f5:	7e 28                	jle    8010061f <consolewrite+0x4f>
801005f7:	8b 5d 0c             	mov    0xc(%ebp),%ebx
801005fa:	8d 3c 33             	lea    (%ebx,%esi,1),%edi
  if(panicked){
801005fd:	8b 15 58 ef 10 80    	mov    0x8010ef58,%edx
80100603:	85 d2                	test   %edx,%edx
80100605:	74 09                	je     80100610 <consolewrite+0x40>
  asm volatile("cli");
80100607:	fa                   	cli
    for(;;)
80100608:	eb fe                	jmp    80100608 <consolewrite+0x38>
8010060a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    consputc(buf[i] & 0xff);
80100610:	0f b6 03             	movzbl (%ebx),%eax
  for(i = 0; i < n; i++)
80100613:	83 c3 01             	add    $0x1,%ebx
80100616:	e8 05 fe ff ff       	call   80100420 <consputc.part.0>
8010061b:	39 fb                	cmp    %edi,%ebx
8010061d:	75 de                	jne    801005fd <consolewrite+0x2d>
  release(&cons.lock);
8010061f:	83 ec 0c             	sub    $0xc,%esp
80100622:	68 20 ef 10 80       	push   $0x8010ef20
80100627:	e8 54 42 00 00       	call   80104880 <release>
  ilock(ip);
8010062c:	58                   	pop    %eax
8010062d:	ff 75 08             	push   0x8(%ebp)
80100630:	e8 0b 13 00 00       	call   80101940 <ilock>

  return n;
}
80100635:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100638:	89 f0                	mov    %esi,%eax
8010063a:	5b                   	pop    %ebx
8010063b:	5e                   	pop    %esi
8010063c:	5f                   	pop    %edi
8010063d:	5d                   	pop    %ebp
8010063e:	c3                   	ret
8010063f:	90                   	nop

80100640 <printint>:
{
80100640:	55                   	push   %ebp
80100641:	89 e5                	mov    %esp,%ebp
80100643:	57                   	push   %edi
80100644:	56                   	push   %esi
80100645:	53                   	push   %ebx
80100646:	89 d3                	mov    %edx,%ebx
80100648:	83 ec 2c             	sub    $0x2c,%esp
  if(sign && (sign = xx < 0))
8010064b:	85 c0                	test   %eax,%eax
8010064d:	79 05                	jns    80100654 <printint+0x14>
8010064f:	83 e1 01             	and    $0x1,%ecx
80100652:	75 5d                	jne    801006b1 <printint+0x71>
80100654:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
8010065b:	89 c1                	mov    %eax,%ecx
  i = 0;
8010065d:	31 f6                	xor    %esi,%esi
8010065f:	90                   	nop
    buf[i++] = digits[x % base];
80100660:	89 c8                	mov    %ecx,%eax
80100662:	31 d2                	xor    %edx,%edx
80100664:	89 f7                	mov    %esi,%edi
80100666:	f7 f3                	div    %ebx
80100668:	8d 76 01             	lea    0x1(%esi),%esi
  }while((x /= base) != 0);
8010066b:	39 d9                	cmp    %ebx,%ecx
    buf[i++] = digits[x % base];
8010066d:	0f b6 92 44 7a 10 80 	movzbl -0x7fef85bc(%edx),%edx
  }while((x /= base) != 0);
80100674:	89 c1                	mov    %eax,%ecx
    buf[i++] = digits[x % base];
80100676:	88 54 35 d7          	mov    %dl,-0x29(%ebp,%esi,1)
  }while((x /= base) != 0);
8010067a:	73 e4                	jae    80100660 <printint+0x20>
  if(sign)
8010067c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
8010067f:	85 d2                	test   %edx,%edx
80100681:	74 07                	je     8010068a <printint+0x4a>
    buf[i++] = '-';
80100683:	c6 44 35 d8 2d       	movb   $0x2d,-0x28(%ebp,%esi,1)
80100688:	89 f7                	mov    %esi,%edi
  while(--i >= 0)
8010068a:	8d 5d d8             	lea    -0x28(%ebp),%ebx
8010068d:	01 df                	add    %ebx,%edi
  if(panicked){
8010068f:	a1 58 ef 10 80       	mov    0x8010ef58,%eax
80100694:	85 c0                	test   %eax,%eax
80100696:	74 08                	je     801006a0 <printint+0x60>
80100698:	fa                   	cli
    for(;;)
80100699:	eb fe                	jmp    80100699 <printint+0x59>
8010069b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    consputc(buf[i]);
801006a0:	0f be 07             	movsbl (%edi),%eax
801006a3:	e8 78 fd ff ff       	call   80100420 <consputc.part.0>
  while(--i >= 0)
801006a8:	39 fb                	cmp    %edi,%ebx
801006aa:	74 10                	je     801006bc <printint+0x7c>
801006ac:	83 ef 01             	sub    $0x1,%edi
801006af:	eb de                	jmp    8010068f <printint+0x4f>
  if(sign && (sign = xx < 0))
801006b1:	c7 45 d4 01 00 00 00 	movl   $0x1,-0x2c(%ebp)
    x = -xx;
801006b8:	f7 d8                	neg    %eax
801006ba:	eb 9f                	jmp    8010065b <printint+0x1b>
}
801006bc:	83 c4 2c             	add    $0x2c,%esp
801006bf:	5b                   	pop    %ebx
801006c0:	5e                   	pop    %esi
801006c1:	5f                   	pop    %edi
801006c2:	5d                   	pop    %ebp
801006c3:	c3                   	ret
801006c4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
801006c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801006cf:	00 

801006d0 <cprintf>:
{
801006d0:	55                   	push   %ebp
801006d1:	89 e5                	mov    %esp,%ebp
801006d3:	57                   	push   %edi
801006d4:	56                   	push   %esi
801006d5:	53                   	push   %ebx
801006d6:	83 ec 1c             	sub    $0x1c,%esp
  locking = cons.locking;
801006d9:	8b 15 54 ef 10 80    	mov    0x8010ef54,%edx
  if (fmt == 0)
801006df:	8b 75 08             	mov    0x8(%ebp),%esi
  if(locking)
801006e2:	85 d2                	test   %edx,%edx
801006e4:	0f 85 06 01 00 00    	jne    801007f0 <cprintf+0x120>
  if (fmt == 0)
801006ea:	85 f6                	test   %esi,%esi
801006ec:	0f 84 c2 01 00 00    	je     801008b4 <cprintf+0x1e4>
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
801006f2:	0f b6 06             	movzbl (%esi),%eax
801006f5:	85 c0                	test   %eax,%eax
801006f7:	74 57                	je     80100750 <cprintf+0x80>
801006f9:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  argp = (uint*)(void*)(&fmt + 1);
801006fc:	8d 7d 0c             	lea    0xc(%ebp),%edi
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
801006ff:	31 db                	xor    %ebx,%ebx
    if(c != '%'){
80100701:	83 f8 25             	cmp    $0x25,%eax
80100704:	75 5a                	jne    80100760 <cprintf+0x90>
    c = fmt[++i] & 0xff;
80100706:	83 c3 01             	add    $0x1,%ebx
80100709:	0f b6 14 1e          	movzbl (%esi,%ebx,1),%edx
    if(c == 0)
8010070d:	85 d2                	test   %edx,%edx
8010070f:	74 34                	je     80100745 <cprintf+0x75>
    switch(c){
80100711:	83 fa 70             	cmp    $0x70,%edx
80100714:	0f 84 b6 00 00 00    	je     801007d0 <cprintf+0x100>
8010071a:	7f 74                	jg     80100790 <cprintf+0xc0>
8010071c:	83 fa 25             	cmp    $0x25,%edx
8010071f:	74 4f                	je     80100770 <cprintf+0xa0>
80100721:	83 fa 64             	cmp    $0x64,%edx
80100724:	75 78                	jne    8010079e <cprintf+0xce>
      printint(*argp++, 10, 1);
80100726:	8b 07                	mov    (%edi),%eax
80100728:	b9 01 00 00 00       	mov    $0x1,%ecx
8010072d:	ba 0a 00 00 00       	mov    $0xa,%edx
80100732:	83 c7 04             	add    $0x4,%edi
80100735:	e8 06 ff ff ff       	call   80100640 <printint>
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
8010073a:	83 c3 01             	add    $0x1,%ebx
8010073d:	0f b6 04 1e          	movzbl (%esi,%ebx,1),%eax
80100741:	85 c0                	test   %eax,%eax
80100743:	75 bc                	jne    80100701 <cprintf+0x31>
80100745:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  if(locking)
80100748:	85 d2                	test   %edx,%edx
8010074a:	0f 85 c9 00 00 00    	jne    80100819 <cprintf+0x149>
}
80100750:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100753:	5b                   	pop    %ebx
80100754:	5e                   	pop    %esi
80100755:	5f                   	pop    %edi
80100756:	5d                   	pop    %ebp
80100757:	c3                   	ret
80100758:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010075f:	00 
  if(panicked){
80100760:	8b 0d 58 ef 10 80    	mov    0x8010ef58,%ecx
80100766:	85 c9                	test   %ecx,%ecx
80100768:	74 18                	je     80100782 <cprintf+0xb2>
8010076a:	fa                   	cli
    for(;;)
8010076b:	eb fe                	jmp    8010076b <cprintf+0x9b>
8010076d:	8d 76 00             	lea    0x0(%esi),%esi
  if(panicked){
80100770:	a1 58 ef 10 80       	mov    0x8010ef58,%eax
80100775:	85 c0                	test   %eax,%eax
80100777:	0f 85 1b 01 00 00    	jne    80100898 <cprintf+0x1c8>
8010077d:	b8 25 00 00 00       	mov    $0x25,%eax
80100782:	e8 99 fc ff ff       	call   80100420 <consputc.part.0>
      break;
80100787:	eb b1                	jmp    8010073a <cprintf+0x6a>
80100789:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    switch(c){
80100790:	83 fa 73             	cmp    $0x73,%edx
80100793:	0f 84 95 00 00 00    	je     8010082e <cprintf+0x15e>
80100799:	83 fa 78             	cmp    $0x78,%edx
8010079c:	74 32                	je     801007d0 <cprintf+0x100>
  if(panicked){
8010079e:	8b 0d 58 ef 10 80    	mov    0x8010ef58,%ecx
801007a4:	85 c9                	test   %ecx,%ecx
801007a6:	0f 85 e5 00 00 00    	jne    80100891 <cprintf+0x1c1>
801007ac:	b8 25 00 00 00       	mov    $0x25,%eax
801007b1:	89 55 e0             	mov    %edx,-0x20(%ebp)
801007b4:	e8 67 fc ff ff       	call   80100420 <consputc.part.0>
801007b9:	a1 58 ef 10 80       	mov    0x8010ef58,%eax
801007be:	85 c0                	test   %eax,%eax
801007c0:	0f 84 da 00 00 00    	je     801008a0 <cprintf+0x1d0>
801007c6:	fa                   	cli
    for(;;)
801007c7:	eb fe                	jmp    801007c7 <cprintf+0xf7>
801007c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
      printint(*argp++, 16, 0);
801007d0:	8b 07                	mov    (%edi),%eax
801007d2:	31 c9                	xor    %ecx,%ecx
801007d4:	ba 10 00 00 00       	mov    $0x10,%edx
801007d9:	83 c7 04             	add    $0x4,%edi
801007dc:	e8 5f fe ff ff       	call   80100640 <printint>
      break;
801007e1:	e9 54 ff ff ff       	jmp    8010073a <cprintf+0x6a>
801007e6:	66 90                	xchg   %ax,%ax
801007e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801007ef:	00 
    acquire(&cons.lock);
801007f0:	83 ec 0c             	sub    $0xc,%esp
801007f3:	89 55 e4             	mov    %edx,-0x1c(%ebp)
801007f6:	68 20 ef 10 80       	push   $0x8010ef20
801007fb:	e8 e0 40 00 00       	call   801048e0 <acquire>
  if (fmt == 0)
80100800:	83 c4 10             	add    $0x10,%esp
80100803:	85 f6                	test   %esi,%esi
80100805:	0f 84 a9 00 00 00    	je     801008b4 <cprintf+0x1e4>
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
8010080b:	0f b6 06             	movzbl (%esi),%eax
8010080e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
80100811:	85 c0                	test   %eax,%eax
80100813:	0f 85 e0 fe ff ff    	jne    801006f9 <cprintf+0x29>
    release(&cons.lock);
80100819:	83 ec 0c             	sub    $0xc,%esp
8010081c:	68 20 ef 10 80       	push   $0x8010ef20
80100821:	e8 5a 40 00 00       	call   80104880 <release>
80100826:	83 c4 10             	add    $0x10,%esp
80100829:	e9 22 ff ff ff       	jmp    80100750 <cprintf+0x80>
      if((s = (char*)*argp++) == 0)
8010082e:	8d 57 04             	lea    0x4(%edi),%edx
80100831:	8b 3f                	mov    (%edi),%edi
80100833:	85 ff                	test   %edi,%edi
80100835:	74 21                	je     80100858 <cprintf+0x188>
      for(; *s; s++)
80100837:	0f be 07             	movsbl (%edi),%eax
8010083a:	84 c0                	test   %al,%al
8010083c:	74 6f                	je     801008ad <cprintf+0x1dd>
8010083e:	89 5d e0             	mov    %ebx,-0x20(%ebp)
80100841:	89 fb                	mov    %edi,%ebx
80100843:	89 f7                	mov    %esi,%edi
80100845:	89 d6                	mov    %edx,%esi
  if(panicked){
80100847:	8b 15 58 ef 10 80    	mov    0x8010ef58,%edx
8010084d:	85 d2                	test   %edx,%edx
8010084f:	74 22                	je     80100873 <cprintf+0x1a3>
80100851:	fa                   	cli
    for(;;)
80100852:	eb fe                	jmp    80100852 <cprintf+0x182>
80100854:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        s = "(null)";
80100858:	89 f7                	mov    %esi,%edi
8010085a:	89 d6                	mov    %edx,%esi
  if(panicked){
8010085c:	8b 15 58 ef 10 80    	mov    0x8010ef58,%edx
        s = "(null)";
80100862:	89 5d e0             	mov    %ebx,-0x20(%ebp)
80100865:	b8 28 00 00 00       	mov    $0x28,%eax
8010086a:	bb 98 75 10 80       	mov    $0x80107598,%ebx
  if(panicked){
8010086f:	85 d2                	test   %edx,%edx
80100871:	75 de                	jne    80100851 <cprintf+0x181>
80100873:	e8 a8 fb ff ff       	call   80100420 <consputc.part.0>
      for(; *s; s++)
80100878:	0f be 43 01          	movsbl 0x1(%ebx),%eax
8010087c:	83 c3 01             	add    $0x1,%ebx
8010087f:	84 c0                	test   %al,%al
80100881:	75 c4                	jne    80100847 <cprintf+0x177>
      if((s = (char*)*argp++) == 0)
80100883:	89 f2                	mov    %esi,%edx
80100885:	8b 5d e0             	mov    -0x20(%ebp),%ebx
80100888:	89 fe                	mov    %edi,%esi
8010088a:	89 d7                	mov    %edx,%edi
8010088c:	e9 a9 fe ff ff       	jmp    8010073a <cprintf+0x6a>
80100891:	fa                   	cli
    for(;;)
80100892:	eb fe                	jmp    80100892 <cprintf+0x1c2>
80100894:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80100898:	fa                   	cli
80100899:	eb fe                	jmp    80100899 <cprintf+0x1c9>
8010089b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
801008a0:	8b 45 e0             	mov    -0x20(%ebp),%eax
801008a3:	e8 78 fb ff ff       	call   80100420 <consputc.part.0>
      break;
801008a8:	e9 8d fe ff ff       	jmp    8010073a <cprintf+0x6a>
      if((s = (char*)*argp++) == 0)
801008ad:	89 d7                	mov    %edx,%edi
801008af:	e9 86 fe ff ff       	jmp    8010073a <cprintf+0x6a>
    panic("null fmt");
801008b4:	83 ec 0c             	sub    $0xc,%esp
801008b7:	68 9f 75 10 80       	push   $0x8010759f
801008bc:	e8 df fa ff ff       	call   801003a0 <panic>
801008c1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
801008c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801008cf:	00 

801008d0 <consoleintr>:
{
801008d0:	55                   	push   %ebp
801008d1:	89 e5                	mov    %esp,%ebp
801008d3:	57                   	push   %edi
801008d4:	56                   	push   %esi
  int c, doprocdump = 0;
801008d5:	31 f6                	xor    %esi,%esi
{
801008d7:	53                   	push   %ebx
801008d8:	83 ec 28             	sub    $0x28,%esp
801008db:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquire(&cons.lock);
801008de:	68 20 ef 10 80       	push   $0x8010ef20
801008e3:	e8 f8 3f 00 00       	call   801048e0 <acquire>
  while((c = getc()) >= 0){
801008e8:	83 c4 10             	add    $0x10,%esp
801008eb:	ff d3                	call   *%ebx
801008ed:	85 c0                	test   %eax,%eax
801008ef:	78 20                	js     80100911 <consoleintr+0x41>
    switch(c){
801008f1:	83 f8 15             	cmp    $0x15,%eax
801008f4:	74 42                	je     80100938 <consoleintr+0x68>
801008f6:	7f 78                	jg     80100970 <consoleintr+0xa0>
801008f8:	83 f8 08             	cmp    $0x8,%eax
801008fb:	74 78                	je     80100975 <consoleintr+0xa5>
801008fd:	83 f8 10             	cmp    $0x10,%eax
80100900:	0f 85 37 01 00 00    	jne    80100a3d <consoleintr+0x16d>
80100906:	be 01 00 00 00       	mov    $0x1,%esi
  while((c = getc()) >= 0){
8010090b:	ff d3                	call   *%ebx
8010090d:	85 c0                	test   %eax,%eax
8010090f:	79 e0                	jns    801008f1 <consoleintr+0x21>
  release(&cons.lock);
80100911:	83 ec 0c             	sub    $0xc,%esp
80100914:	68 20 ef 10 80       	push   $0x8010ef20
80100919:	e8 62 3f 00 00       	call   80104880 <release>
  if(doprocdump) {
8010091e:	83 c4 10             	add    $0x10,%esp
80100921:	85 f6                	test   %esi,%esi
80100923:	0f 85 7a 01 00 00    	jne    80100aa3 <consoleintr+0x1d3>
}
80100929:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010092c:	5b                   	pop    %ebx
8010092d:	5e                   	pop    %esi
8010092e:	5f                   	pop    %edi
8010092f:	5d                   	pop    %ebp
80100930:	c3                   	ret
80100931:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
      while(input.e != input.w &&
80100938:	a1 08 ef 10 80       	mov    0x8010ef08,%eax
8010093d:	39 05 04 ef 10 80    	cmp    %eax,0x8010ef04
80100943:	74 a6                	je     801008eb <consoleintr+0x1b>
            input.buf[(input.e-1) % INPUT_BUF] != '\n'){
80100945:	83 e8 01             	sub    $0x1,%eax
80100948:	89 c2                	mov    %eax,%edx
8010094a:	83 e2 7f             	and    $0x7f,%edx
      while(input.e != input.w &&
8010094d:	80 ba 80 ee 10 80 0a 	cmpb   $0xa,-0x7fef1180(%edx)
80100954:	74 95                	je     801008eb <consoleintr+0x1b>
  if(panicked){
80100956:	8b 15 58 ef 10 80    	mov    0x8010ef58,%edx
        input.e--;
8010095c:	a3 08 ef 10 80       	mov    %eax,0x8010ef08
  if(panicked){
80100961:	85 d2                	test   %edx,%edx
80100963:	74 3b                	je     801009a0 <consoleintr+0xd0>
80100965:	fa                   	cli
    for(;;)
80100966:	eb fe                	jmp    80100966 <consoleintr+0x96>
80100968:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010096f:	00 
    switch(c){
80100970:	83 f8 7f             	cmp    $0x7f,%eax
80100973:	75 4b                	jne    801009c0 <consoleintr+0xf0>
      if(input.e != input.w){
80100975:	a1 08 ef 10 80       	mov    0x8010ef08,%eax
8010097a:	3b 05 04 ef 10 80    	cmp    0x8010ef04,%eax
80100980:	0f 84 65 ff ff ff    	je     801008eb <consoleintr+0x1b>
        input.e--;
80100986:	83 e8 01             	sub    $0x1,%eax
80100989:	a3 08 ef 10 80       	mov    %eax,0x8010ef08
  if(panicked){
8010098e:	a1 58 ef 10 80       	mov    0x8010ef58,%eax
80100993:	85 c0                	test   %eax,%eax
80100995:	0f 84 f9 00 00 00    	je     80100a94 <consoleintr+0x1c4>
8010099b:	fa                   	cli
    for(;;)
8010099c:	eb fe                	jmp    8010099c <consoleintr+0xcc>
8010099e:	66 90                	xchg   %ax,%ax
801009a0:	b8 00 01 00 00       	mov    $0x100,%eax
801009a5:	e8 76 fa ff ff       	call   80100420 <consputc.part.0>
      while(input.e != input.w &&
801009aa:	a1 08 ef 10 80       	mov    0x8010ef08,%eax
801009af:	3b 05 04 ef 10 80    	cmp    0x8010ef04,%eax
801009b5:	75 8e                	jne    80100945 <consoleintr+0x75>
801009b7:	e9 2f ff ff ff       	jmp    801008eb <consoleintr+0x1b>
801009bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
      if(c != 0 && input.e-input.r < INPUT_BUF){
801009c0:	8b 15 08 ef 10 80    	mov    0x8010ef08,%edx
801009c6:	89 d1                	mov    %edx,%ecx
801009c8:	2b 0d 00 ef 10 80    	sub    0x8010ef00,%ecx
801009ce:	83 f9 7f             	cmp    $0x7f,%ecx
801009d1:	0f 87 14 ff ff ff    	ja     801008eb <consoleintr+0x1b>
  if(panicked){
801009d7:	8b 3d 58 ef 10 80    	mov    0x8010ef58,%edi
        input.buf[input.e++ % INPUT_BUF] = c;
801009dd:	8d 4a 01             	lea    0x1(%edx),%ecx
801009e0:	83 e2 7f             	and    $0x7f,%edx
801009e3:	89 0d 08 ef 10 80    	mov    %ecx,0x8010ef08
801009e9:	88 82 80 ee 10 80    	mov    %al,-0x7fef1180(%edx)
  if(panicked){
801009ef:	85 ff                	test   %edi,%edi
801009f1:	0f 85 b8 00 00 00    	jne    80100aaf <consoleintr+0x1df>
801009f7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
801009fa:	e8 21 fa ff ff       	call   80100420 <consputc.part.0>
        if(c == '\n' || c == C('D') || input.e == input.r+INPUT_BUF){
801009ff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
80100a02:	8b 15 08 ef 10 80    	mov    0x8010ef08,%edx
80100a08:	83 f8 0a             	cmp    $0xa,%eax
80100a0b:	74 15                	je     80100a22 <consoleintr+0x152>
80100a0d:	83 f8 04             	cmp    $0x4,%eax
80100a10:	74 10                	je     80100a22 <consoleintr+0x152>
80100a12:	a1 00 ef 10 80       	mov    0x8010ef00,%eax
80100a17:	83 e8 80             	sub    $0xffffff80,%eax
80100a1a:	39 d0                	cmp    %edx,%eax
80100a1c:	0f 85 c9 fe ff ff    	jne    801008eb <consoleintr+0x1b>
          wakeup(&input.r);
80100a22:	83 ec 0c             	sub    $0xc,%esp
          input.w = input.e;
80100a25:	89 15 04 ef 10 80    	mov    %edx,0x8010ef04
          wakeup(&input.r);
80100a2b:	68 00 ef 10 80       	push   $0x8010ef00
80100a30:	e8 9b 39 00 00       	call   801043d0 <wakeup>
80100a35:	83 c4 10             	add    $0x10,%esp
80100a38:	e9 ae fe ff ff       	jmp    801008eb <consoleintr+0x1b>
      if(c != 0 && input.e-input.r < INPUT_BUF){
80100a3d:	85 c0                	test   %eax,%eax
80100a3f:	0f 84 a6 fe ff ff    	je     801008eb <consoleintr+0x1b>
80100a45:	8b 15 08 ef 10 80    	mov    0x8010ef08,%edx
80100a4b:	89 d1                	mov    %edx,%ecx
80100a4d:	2b 0d 00 ef 10 80    	sub    0x8010ef00,%ecx
80100a53:	83 f9 7f             	cmp    $0x7f,%ecx
80100a56:	0f 87 8f fe ff ff    	ja     801008eb <consoleintr+0x1b>
        input.buf[input.e++ % INPUT_BUF] = c;
80100a5c:	8d 4a 01             	lea    0x1(%edx),%ecx
  if(panicked){
80100a5f:	8b 3d 58 ef 10 80    	mov    0x8010ef58,%edi
        input.buf[input.e++ % INPUT_BUF] = c;
80100a65:	83 e2 7f             	and    $0x7f,%edx
        c = (c == '\r') ? '\n' : c;
80100a68:	83 f8 0d             	cmp    $0xd,%eax
80100a6b:	0f 85 72 ff ff ff    	jne    801009e3 <consoleintr+0x113>
        input.buf[input.e++ % INPUT_BUF] = c;
80100a71:	89 0d 08 ef 10 80    	mov    %ecx,0x8010ef08
80100a77:	c6 82 80 ee 10 80 0a 	movb   $0xa,-0x7fef1180(%edx)
  if(panicked){
80100a7e:	85 ff                	test   %edi,%edi
80100a80:	75 2d                	jne    80100aaf <consoleintr+0x1df>
80100a82:	b8 0a 00 00 00       	mov    $0xa,%eax
80100a87:	e8 94 f9 ff ff       	call   80100420 <consputc.part.0>
          input.w = input.e;
80100a8c:	8b 15 08 ef 10 80    	mov    0x8010ef08,%edx
80100a92:	eb 8e                	jmp    80100a22 <consoleintr+0x152>
80100a94:	b8 00 01 00 00       	mov    $0x100,%eax
80100a99:	e8 82 f9 ff ff       	call   80100420 <consputc.part.0>
80100a9e:	e9 48 fe ff ff       	jmp    801008eb <consoleintr+0x1b>
}
80100aa3:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100aa6:	5b                   	pop    %ebx
80100aa7:	5e                   	pop    %esi
80100aa8:	5f                   	pop    %edi
80100aa9:	5d                   	pop    %ebp
    procdump();  // now call procdump() wo. cons.lock held
80100aaa:	e9 01 3a 00 00       	jmp    801044b0 <procdump>
80100aaf:	fa                   	cli
    for(;;)
80100ab0:	eb fe                	jmp    80100ab0 <consoleintr+0x1e0>
80100ab2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80100ab8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100abf:	00 

80100ac0 <consoleinit>:

void
consoleinit(void)
{
80100ac0:	55                   	push   %ebp
80100ac1:	89 e5                	mov    %esp,%ebp
80100ac3:	83 ec 10             	sub    $0x10,%esp
  initlock(&cons.lock, "console");
80100ac6:	68 a8 75 10 80       	push   $0x801075a8
80100acb:	68 20 ef 10 80       	push   $0x8010ef20
80100ad0:	e8 eb 3b 00 00       	call   801046c0 <initlock>

  devsw[CONSOLE].write = consolewrite;
  devsw[CONSOLE].read = consoleread;
  cons.locking = 1;

  ioapicenable(IRQ_KBD, 0);
80100ad5:	58                   	pop    %eax
80100ad6:	5a                   	pop    %edx
80100ad7:	6a 00                	push   $0x0
80100ad9:	6a 01                	push   $0x1
  devsw[CONSOLE].write = consolewrite;
80100adb:	c7 05 0c f9 10 80 d0 	movl   $0x801005d0,0x8010f90c
80100ae2:	05 10 80 
  devsw[CONSOLE].read = consoleread;
80100ae5:	c7 05 08 f9 10 80 a0 	movl   $0x801002a0,0x8010f908
80100aec:	02 10 80 
  cons.locking = 1;
80100aef:	c7 05 54 ef 10 80 01 	movl   $0x1,0x8010ef54
80100af6:	00 00 00 
  ioapicenable(IRQ_KBD, 0);
80100af9:	e8 82 1b 00 00       	call   80102680 <ioapicenable>
}
80100afe:	83 c4 10             	add    $0x10,%esp
80100b01:	c9                   	leave
80100b02:	c3                   	ret
80100b03:	66 90                	xchg   %ax,%ax
80100b05:	66 90                	xchg   %ax,%ax
80100b07:	66 90                	xchg   %ax,%ax
80100b09:	66 90                	xchg   %ax,%ax
80100b0b:	66 90                	xchg   %ax,%ax
80100b0d:	66 90                	xchg   %ax,%ax
80100b0f:	90                   	nop

80100b10 <exec>:
#include "x86.h"
#include "elf.h"

int
exec(char *path, char **argv)
{
80100b10:	55                   	push   %ebp
80100b11:	89 e5                	mov    %esp,%ebp
80100b13:	57                   	push   %edi
80100b14:	56                   	push   %esi
80100b15:	53                   	push   %ebx
80100b16:	81 ec 0c 01 00 00    	sub    $0x10c,%esp
  uint argc, sz, sp, ustack[3+MAXARG+1];
  struct elfhdr elf;
  struct inode *ip;
  struct proghdr ph;
  pde_t *pgdir, *oldpgdir;
  struct proc *curproc = myproc();
80100b1c:	e8 ff 30 00 00       	call   80103c20 <myproc>
80100b21:	89 85 ec fe ff ff    	mov    %eax,-0x114(%ebp)

  begin_op();
80100b27:	e8 b4 24 00 00       	call   80102fe0 <begin_op>

  if((ip = namei(path)) == 0){
80100b2c:	83 ec 0c             	sub    $0xc,%esp
80100b2f:	ff 75 08             	push   0x8(%ebp)
80100b32:	e8 49 17 00 00       	call   80102280 <namei>
80100b37:	83 c4 10             	add    $0x10,%esp
80100b3a:	85 c0                	test   %eax,%eax
80100b3c:	0f 84 30 03 00 00    	je     80100e72 <exec+0x362>
    end_op();
    cprintf("exec: fail\n");
    return -1;
  }
  ilock(ip);
80100b42:	83 ec 0c             	sub    $0xc,%esp
80100b45:	89 c7                	mov    %eax,%edi
80100b47:	50                   	push   %eax
80100b48:	e8 f3 0d 00 00       	call   80101940 <ilock>
  pgdir = 0;

  // Check ELF header
  if(readi(ip, (char*)&elf, 0, sizeof(elf)) != sizeof(elf))
80100b4d:	8d 85 24 ff ff ff    	lea    -0xdc(%ebp),%eax
80100b53:	6a 34                	push   $0x34
80100b55:	6a 00                	push   $0x0
80100b57:	50                   	push   %eax
80100b58:	57                   	push   %edi
80100b59:	e8 22 11 00 00       	call   80101c80 <readi>
80100b5e:	83 c4 20             	add    $0x20,%esp
80100b61:	83 f8 34             	cmp    $0x34,%eax
80100b64:	0f 85 01 01 00 00    	jne    80100c6b <exec+0x15b>
    goto bad;
  if(elf.magic != ELF_MAGIC)
80100b6a:	81 bd 24 ff ff ff 7f 	cmpl   $0x464c457f,-0xdc(%ebp)
80100b71:	45 4c 46 
80100b74:	0f 85 f1 00 00 00    	jne    80100c6b <exec+0x15b>
    goto bad;

  if((pgdir = setupkvm()) == 0)
80100b7a:	e8 81 66 00 00       	call   80107200 <setupkvm>
80100b7f:	89 85 f4 fe ff ff    	mov    %eax,-0x10c(%ebp)
80100b85:	85 c0                	test   %eax,%eax
80100b87:	0f 84 de 00 00 00    	je     80100c6b <exec+0x15b>
    goto bad;

  // Load program into memory.
  sz = 0;
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
80100b8d:	66 83 bd 50 ff ff ff 	cmpw   $0x0,-0xb0(%ebp)
80100b94:	00 
80100b95:	0f 84 a7 02 00 00    	je     80100e42 <exec+0x332>
  sz = 0;
80100b9b:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
80100ba2:	00 00 00 
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
80100ba5:	8b 9d 40 ff ff ff    	mov    -0xc0(%ebp),%ebx
80100bab:	31 f6                	xor    %esi,%esi
80100bad:	e9 8c 00 00 00       	jmp    80100c3e <exec+0x12e>
80100bb2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    if(readi(ip, (char*)&ph, off, sizeof(ph)) != sizeof(ph))
      goto bad;
    if(ph.type != ELF_PROG_LOAD)
80100bb8:	83 bd 04 ff ff ff 01 	cmpl   $0x1,-0xfc(%ebp)
80100bbf:	75 6c                	jne    80100c2d <exec+0x11d>
      continue;
    if(ph.memsz < ph.filesz)
80100bc1:	8b 85 18 ff ff ff    	mov    -0xe8(%ebp),%eax
80100bc7:	3b 85 14 ff ff ff    	cmp    -0xec(%ebp),%eax
80100bcd:	0f 82 87 00 00 00    	jb     80100c5a <exec+0x14a>
      goto bad;
    if(ph.vaddr + ph.memsz < ph.vaddr)
80100bd3:	03 85 0c ff ff ff    	add    -0xf4(%ebp),%eax
80100bd9:	72 7f                	jb     80100c5a <exec+0x14a>
      goto bad;
    if((sz = allocuvm(pgdir, sz, ph.vaddr + ph.memsz)) == 0)
80100bdb:	83 ec 04             	sub    $0x4,%esp
80100bde:	50                   	push   %eax
80100bdf:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
80100be5:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
80100beb:	e8 40 64 00 00       	call   80107030 <allocuvm>
80100bf0:	83 c4 10             	add    $0x10,%esp
80100bf3:	89 85 f0 fe ff ff    	mov    %eax,-0x110(%ebp)
80100bf9:	85 c0                	test   %eax,%eax
80100bfb:	74 5d                	je     80100c5a <exec+0x14a>
      goto bad;
    if(ph.vaddr % PGSIZE != 0)
80100bfd:	8b 85 0c ff ff ff    	mov    -0xf4(%ebp),%eax
80100c03:	a9 ff 0f 00 00       	test   $0xfff,%eax
80100c08:	75 50                	jne    80100c5a <exec+0x14a>
      goto bad;
    if(loaduvm(pgdir, (char*)ph.vaddr, ip, ph.off, ph.filesz) < 0)
80100c0a:	83 ec 0c             	sub    $0xc,%esp
80100c0d:	ff b5 14 ff ff ff    	push   -0xec(%ebp)
80100c13:	ff b5 08 ff ff ff    	push   -0xf8(%ebp)
80100c19:	57                   	push   %edi
80100c1a:	50                   	push   %eax
80100c1b:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
80100c21:	e8 3a 63 00 00       	call   80106f60 <loaduvm>
80100c26:	83 c4 20             	add    $0x20,%esp
80100c29:	85 c0                	test   %eax,%eax
80100c2b:	78 2d                	js     80100c5a <exec+0x14a>
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
80100c2d:	0f b7 85 50 ff ff ff 	movzwl -0xb0(%ebp),%eax
80100c34:	83 c6 01             	add    $0x1,%esi
80100c37:	83 c3 20             	add    $0x20,%ebx
80100c3a:	39 f0                	cmp    %esi,%eax
80100c3c:	7e 52                	jle    80100c90 <exec+0x180>
    if(readi(ip, (char*)&ph, off, sizeof(ph)) != sizeof(ph))
80100c3e:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
80100c44:	6a 20                	push   $0x20
80100c46:	53                   	push   %ebx
80100c47:	50                   	push   %eax
80100c48:	57                   	push   %edi
80100c49:	e8 32 10 00 00       	call   80101c80 <readi>
80100c4e:	83 c4 10             	add    $0x10,%esp
80100c51:	83 f8 20             	cmp    $0x20,%eax
80100c54:	0f 84 5e ff ff ff    	je     80100bb8 <exec+0xa8>
  freevm(oldpgdir);
  return 0;

 bad:
  if(pgdir)
    freevm(pgdir);
80100c5a:	83 ec 0c             	sub    $0xc,%esp
80100c5d:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
80100c63:	e8 18 65 00 00       	call   80107180 <freevm>
  if(ip){
80100c68:	83 c4 10             	add    $0x10,%esp
    iunlockput(ip);
80100c6b:	83 ec 0c             	sub    $0xc,%esp
80100c6e:	57                   	push   %edi
80100c6f:	e8 8c 0f 00 00       	call   80101c00 <iunlockput>
    end_op();
80100c74:	e8 d7 23 00 00       	call   80103050 <end_op>
80100c79:	83 c4 10             	add    $0x10,%esp
    return -1;
80100c7c:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  }
  return -1;
}
80100c81:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100c84:	5b                   	pop    %ebx
80100c85:	5e                   	pop    %esi
80100c86:	5f                   	pop    %edi
80100c87:	5d                   	pop    %ebp
80100c88:	c3                   	ret
80100c89:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  sz = PGROUNDUP(sz);
80100c90:	8b b5 f0 fe ff ff    	mov    -0x110(%ebp),%esi
80100c96:	81 c6 ff 0f 00 00    	add    $0xfff,%esi
80100c9c:	81 e6 00 f0 ff ff    	and    $0xfffff000,%esi
  if((sz = allocuvm(pgdir, sz, sz + 2*PGSIZE)) == 0)
80100ca2:	8d 9e 00 20 00 00    	lea    0x2000(%esi),%ebx
  iunlockput(ip);
80100ca8:	83 ec 0c             	sub    $0xc,%esp
80100cab:	57                   	push   %edi
80100cac:	e8 4f 0f 00 00       	call   80101c00 <iunlockput>
  end_op();
80100cb1:	e8 9a 23 00 00       	call   80103050 <end_op>
  if((sz = allocuvm(pgdir, sz, sz + 2*PGSIZE)) == 0)
80100cb6:	83 c4 0c             	add    $0xc,%esp
80100cb9:	53                   	push   %ebx
80100cba:	56                   	push   %esi
80100cbb:	8b b5 f4 fe ff ff    	mov    -0x10c(%ebp),%esi
80100cc1:	56                   	push   %esi
80100cc2:	e8 69 63 00 00       	call   80107030 <allocuvm>
80100cc7:	83 c4 10             	add    $0x10,%esp
80100cca:	89 c7                	mov    %eax,%edi
80100ccc:	85 c0                	test   %eax,%eax
80100cce:	0f 84 86 00 00 00    	je     80100d5a <exec+0x24a>
  clearpteu(pgdir, (char*)(sz - 2*PGSIZE));
80100cd4:	83 ec 08             	sub    $0x8,%esp
80100cd7:	8d 80 00 e0 ff ff    	lea    -0x2000(%eax),%eax
  sp = sz;
80100cdd:	89 fb                	mov    %edi,%ebx
  clearpteu(pgdir, (char*)(sz - 2*PGSIZE));
80100cdf:	50                   	push   %eax
80100ce0:	56                   	push   %esi
  for(argc = 0; argv[argc]; argc++) {
80100ce1:	31 f6                	xor    %esi,%esi
  clearpteu(pgdir, (char*)(sz - 2*PGSIZE));
80100ce3:	e8 b8 65 00 00       	call   801072a0 <clearpteu>
  for(argc = 0; argv[argc]; argc++) {
80100ce8:	8b 45 0c             	mov    0xc(%ebp),%eax
80100ceb:	83 c4 10             	add    $0x10,%esp
80100cee:	8b 10                	mov    (%eax),%edx
80100cf0:	85 d2                	test   %edx,%edx
80100cf2:	0f 84 56 01 00 00    	je     80100e4e <exec+0x33e>
80100cf8:	89 bd f0 fe ff ff    	mov    %edi,-0x110(%ebp)
80100cfe:	8b 7d 0c             	mov    0xc(%ebp),%edi
80100d01:	eb 23                	jmp    80100d26 <exec+0x216>
80100d03:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80100d08:	8d 46 01             	lea    0x1(%esi),%eax
    ustack[3+argc] = sp;
80100d0b:	89 9c b5 64 ff ff ff 	mov    %ebx,-0x9c(%ebp,%esi,4)
80100d12:	8d 8d 58 ff ff ff    	lea    -0xa8(%ebp),%ecx
  for(argc = 0; argv[argc]; argc++) {
80100d18:	8b 14 87             	mov    (%edi,%eax,4),%edx
80100d1b:	85 d2                	test   %edx,%edx
80100d1d:	74 51                	je     80100d70 <exec+0x260>
    if(argc >= MAXARG)
80100d1f:	83 f8 20             	cmp    $0x20,%eax
80100d22:	74 36                	je     80100d5a <exec+0x24a>
80100d24:	89 c6                	mov    %eax,%esi
    sp = (sp - (strlen(argv[argc]) + 1)) & ~3;
80100d26:	83 ec 0c             	sub    $0xc,%esp
80100d29:	52                   	push   %edx
80100d2a:	e8 d1 3e 00 00       	call   80104c00 <strlen>
80100d2f:	29 c3                	sub    %eax,%ebx
    if(copyout(pgdir, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
80100d31:	58                   	pop    %eax
80100d32:	ff 34 b7             	push   (%edi,%esi,4)
    sp = (sp - (strlen(argv[argc]) + 1)) & ~3;
80100d35:	83 eb 01             	sub    $0x1,%ebx
80100d38:	83 e3 fc             	and    $0xfffffffc,%ebx
    if(copyout(pgdir, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
80100d3b:	e8 c0 3e 00 00       	call   80104c00 <strlen>
80100d40:	83 c0 01             	add    $0x1,%eax
80100d43:	50                   	push   %eax
80100d44:	ff 34 b7             	push   (%edi,%esi,4)
80100d47:	53                   	push   %ebx
80100d48:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
80100d4e:	e8 0d 67 00 00       	call   80107460 <copyout>
80100d53:	83 c4 20             	add    $0x20,%esp
80100d56:	85 c0                	test   %eax,%eax
80100d58:	79 ae                	jns    80100d08 <exec+0x1f8>
    freevm(pgdir);
80100d5a:	83 ec 0c             	sub    $0xc,%esp
80100d5d:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
80100d63:	e8 18 64 00 00       	call   80107180 <freevm>
80100d68:	83 c4 10             	add    $0x10,%esp
80100d6b:	e9 0c ff ff ff       	jmp    80100c7c <exec+0x16c>
  ustack[2] = sp - (argc+1)*4;  // argv pointer
80100d70:	8d 14 b5 08 00 00 00 	lea    0x8(,%esi,4),%edx
  ustack[3+argc] = 0;
80100d77:	8b bd f0 fe ff ff    	mov    -0x110(%ebp),%edi
80100d7d:	89 85 e8 fe ff ff    	mov    %eax,-0x118(%ebp)
80100d83:	8d 46 04             	lea    0x4(%esi),%eax
  sp -= (3+argc+1) * 4;
80100d86:	8d 72 0c             	lea    0xc(%edx),%esi
  ustack[3+argc] = 0;
80100d89:	c7 84 85 58 ff ff ff 	movl   $0x0,-0xa8(%ebp,%eax,4)
80100d90:	00 00 00 00 
  ustack[1] = argc;
80100d94:	8b 85 e8 fe ff ff    	mov    -0x118(%ebp),%eax
  ustack[0] = 0xffffffff;  // fake return PC
80100d9a:	c7 85 58 ff ff ff ff 	movl   $0xffffffff,-0xa8(%ebp)
80100da1:	ff ff ff 
  ustack[1] = argc;
80100da4:	89 85 5c ff ff ff    	mov    %eax,-0xa4(%ebp)
  ustack[2] = sp - (argc+1)*4;  // argv pointer
80100daa:	89 d8                	mov    %ebx,%eax
  sp -= (3+argc+1) * 4;
80100dac:	29 f3                	sub    %esi,%ebx
  ustack[2] = sp - (argc+1)*4;  // argv pointer
80100dae:	29 d0                	sub    %edx,%eax
80100db0:	89 85 60 ff ff ff    	mov    %eax,-0xa0(%ebp)
  if(copyout(pgdir, sp, ustack, (3+argc+1)*4) < 0)
80100db6:	56                   	push   %esi
80100db7:	51                   	push   %ecx
80100db8:	53                   	push   %ebx
80100db9:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
80100dbf:	e8 9c 66 00 00       	call   80107460 <copyout>
80100dc4:	83 c4 10             	add    $0x10,%esp
80100dc7:	85 c0                	test   %eax,%eax
80100dc9:	78 8f                	js     80100d5a <exec+0x24a>
  for(last=s=path; *s; s++)
80100dcb:	8b 45 08             	mov    0x8(%ebp),%eax
80100dce:	8b 55 08             	mov    0x8(%ebp),%edx
80100dd1:	0f b6 00             	movzbl (%eax),%eax
80100dd4:	84 c0                	test   %al,%al
80100dd6:	74 17                	je     80100def <exec+0x2df>
80100dd8:	89 d1                	mov    %edx,%ecx
80100dda:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      last = s+1;
80100de0:	83 c1 01             	add    $0x1,%ecx
80100de3:	3c 2f                	cmp    $0x2f,%al
  for(last=s=path; *s; s++)
80100de5:	0f b6 01             	movzbl (%ecx),%eax
      last = s+1;
80100de8:	0f 44 d1             	cmove  %ecx,%edx
  for(last=s=path; *s; s++)
80100deb:	84 c0                	test   %al,%al
80100ded:	75 f1                	jne    80100de0 <exec+0x2d0>
  safestrcpy(curproc->name, last, sizeof(curproc->name));
80100def:	83 ec 04             	sub    $0x4,%esp
80100df2:	6a 10                	push   $0x10
80100df4:	52                   	push   %edx
80100df5:	8b b5 ec fe ff ff    	mov    -0x114(%ebp),%esi
80100dfb:	8d 46 6c             	lea    0x6c(%esi),%eax
80100dfe:	50                   	push   %eax
80100dff:	e8 ac 3d 00 00       	call   80104bb0 <safestrcpy>
  curproc->pgdir = pgdir;
80100e04:	8b 8d f4 fe ff ff    	mov    -0x10c(%ebp),%ecx
  oldpgdir = curproc->pgdir;
80100e0a:	89 f0                	mov    %esi,%eax
80100e0c:	8b 76 04             	mov    0x4(%esi),%esi
  curproc->sz = sz;
80100e0f:	89 38                	mov    %edi,(%eax)
  curproc->pgdir = pgdir;
80100e11:	89 48 04             	mov    %ecx,0x4(%eax)
  curproc->tf->eip = elf.entry;  // main
80100e14:	89 c1                	mov    %eax,%ecx
80100e16:	8b 95 3c ff ff ff    	mov    -0xc4(%ebp),%edx
80100e1c:	8b 40 18             	mov    0x18(%eax),%eax
80100e1f:	89 50 38             	mov    %edx,0x38(%eax)
  curproc->tf->esp = sp;
80100e22:	8b 41 18             	mov    0x18(%ecx),%eax
80100e25:	89 58 44             	mov    %ebx,0x44(%eax)
  switchuvm(curproc);
80100e28:	89 0c 24             	mov    %ecx,(%esp)
80100e2b:	e8 a0 5f 00 00       	call   80106dd0 <switchuvm>
  freevm(oldpgdir);
80100e30:	89 34 24             	mov    %esi,(%esp)
80100e33:	e8 48 63 00 00       	call   80107180 <freevm>
  return 0;
80100e38:	83 c4 10             	add    $0x10,%esp
80100e3b:	31 c0                	xor    %eax,%eax
80100e3d:	e9 3f fe ff ff       	jmp    80100c81 <exec+0x171>
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
80100e42:	bb 00 20 00 00       	mov    $0x2000,%ebx
80100e47:	31 f6                	xor    %esi,%esi
80100e49:	e9 5a fe ff ff       	jmp    80100ca8 <exec+0x198>
  for(argc = 0; argv[argc]; argc++) {
80100e4e:	be 10 00 00 00       	mov    $0x10,%esi
80100e53:	ba 04 00 00 00       	mov    $0x4,%edx
80100e58:	b8 03 00 00 00       	mov    $0x3,%eax
80100e5d:	c7 85 e8 fe ff ff 00 	movl   $0x0,-0x118(%ebp)
80100e64:	00 00 00 
80100e67:	8d 8d 58 ff ff ff    	lea    -0xa8(%ebp),%ecx
80100e6d:	e9 17 ff ff ff       	jmp    80100d89 <exec+0x279>
    end_op();
80100e72:	e8 d9 21 00 00       	call   80103050 <end_op>
    cprintf("exec: fail\n");
80100e77:	83 ec 0c             	sub    $0xc,%esp
80100e7a:	68 b0 75 10 80       	push   $0x801075b0
80100e7f:	e8 4c f8 ff ff       	call   801006d0 <cprintf>
    return -1;
80100e84:	83 c4 10             	add    $0x10,%esp
80100e87:	e9 f0 fd ff ff       	jmp    80100c7c <exec+0x16c>
80100e8c:	66 90                	xchg   %ax,%ax
80100e8e:	66 90                	xchg   %ax,%ax
80100e90:	66 90                	xchg   %ax,%ax
80100e92:	66 90                	xchg   %ax,%ax
80100e94:	66 90                	xchg   %ax,%ax
80100e96:	66 90                	xchg   %ax,%ax
80100e98:	66 90                	xchg   %ax,%ax
80100e9a:	66 90                	xchg   %ax,%ax
80100e9c:	66 90                	xchg   %ax,%ax
80100e9e:	66 90                	xchg   %ax,%ax

80100ea0 <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
80100ea0:	55                   	push   %ebp
80100ea1:	89 e5                	mov    %esp,%ebp
80100ea3:	83 ec 10             	sub    $0x10,%esp
  initlock(&ftable.lock, "ftable");
80100ea6:	68 bc 75 10 80       	push   $0x801075bc
80100eab:	68 60 ef 10 80       	push   $0x8010ef60
80100eb0:	e8 0b 38 00 00       	call   801046c0 <initlock>
}
80100eb5:	83 c4 10             	add    $0x10,%esp
80100eb8:	c9                   	leave
80100eb9:	c3                   	ret
80100eba:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80100ec0 <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
80100ec0:	55                   	push   %ebp
80100ec1:	89 e5                	mov    %esp,%ebp
80100ec3:	53                   	push   %ebx
  struct file *f;

  acquire(&ftable.lock);
  for(f = ftable.file; f < ftable.file + NFILE; f++){
80100ec4:	bb 94 ef 10 80       	mov    $0x8010ef94,%ebx
{
80100ec9:	83 ec 10             	sub    $0x10,%esp
  acquire(&ftable.lock);
80100ecc:	68 60 ef 10 80       	push   $0x8010ef60
80100ed1:	e8 0a 3a 00 00       	call   801048e0 <acquire>
80100ed6:	83 c4 10             	add    $0x10,%esp
80100ed9:	eb 10                	jmp    80100eeb <filealloc+0x2b>
80100edb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  for(f = ftable.file; f < ftable.file + NFILE; f++){
80100ee0:	83 c3 18             	add    $0x18,%ebx
80100ee3:	81 fb f4 f8 10 80    	cmp    $0x8010f8f4,%ebx
80100ee9:	74 25                	je     80100f10 <filealloc+0x50>
    if(f->ref == 0){
80100eeb:	8b 43 04             	mov    0x4(%ebx),%eax
80100eee:	85 c0                	test   %eax,%eax
80100ef0:	75 ee                	jne    80100ee0 <filealloc+0x20>
      f->ref = 1;
      release(&ftable.lock);
80100ef2:	83 ec 0c             	sub    $0xc,%esp
      f->ref = 1;
80100ef5:	c7 43 04 01 00 00 00 	movl   $0x1,0x4(%ebx)
      release(&ftable.lock);
80100efc:	68 60 ef 10 80       	push   $0x8010ef60
80100f01:	e8 7a 39 00 00       	call   80104880 <release>
      return f;
    }
  }
  release(&ftable.lock);
  return 0;
}
80100f06:	89 d8                	mov    %ebx,%eax
      return f;
80100f08:	83 c4 10             	add    $0x10,%esp
}
80100f0b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80100f0e:	c9                   	leave
80100f0f:	c3                   	ret
  release(&ftable.lock);
80100f10:	83 ec 0c             	sub    $0xc,%esp
  return 0;
80100f13:	31 db                	xor    %ebx,%ebx
  release(&ftable.lock);
80100f15:	68 60 ef 10 80       	push   $0x8010ef60
80100f1a:	e8 61 39 00 00       	call   80104880 <release>
}
80100f1f:	89 d8                	mov    %ebx,%eax
  return 0;
80100f21:	83 c4 10             	add    $0x10,%esp
}
80100f24:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80100f27:	c9                   	leave
80100f28:	c3                   	ret
80100f29:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80100f30 <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
80100f30:	55                   	push   %ebp
80100f31:	89 e5                	mov    %esp,%ebp
80100f33:	53                   	push   %ebx
80100f34:	83 ec 10             	sub    $0x10,%esp
80100f37:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquire(&ftable.lock);
80100f3a:	68 60 ef 10 80       	push   $0x8010ef60
80100f3f:	e8 9c 39 00 00       	call   801048e0 <acquire>
  if(f->ref < 1)
80100f44:	8b 43 04             	mov    0x4(%ebx),%eax
80100f47:	83 c4 10             	add    $0x10,%esp
80100f4a:	85 c0                	test   %eax,%eax
80100f4c:	7e 1a                	jle    80100f68 <filedup+0x38>
    panic("filedup");
  f->ref++;
80100f4e:	83 c0 01             	add    $0x1,%eax
  release(&ftable.lock);
80100f51:	83 ec 0c             	sub    $0xc,%esp
  f->ref++;
80100f54:	89 43 04             	mov    %eax,0x4(%ebx)
  release(&ftable.lock);
80100f57:	68 60 ef 10 80       	push   $0x8010ef60
80100f5c:	e8 1f 39 00 00       	call   80104880 <release>
  return f;
}
80100f61:	89 d8                	mov    %ebx,%eax
80100f63:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80100f66:	c9                   	leave
80100f67:	c3                   	ret
    panic("filedup");
80100f68:	83 ec 0c             	sub    $0xc,%esp
80100f6b:	68 c3 75 10 80       	push   $0x801075c3
80100f70:	e8 2b f4 ff ff       	call   801003a0 <panic>
80100f75:	8d 76 00             	lea    0x0(%esi),%esi
80100f78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100f7f:	00 

80100f80 <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
80100f80:	55                   	push   %ebp
80100f81:	89 e5                	mov    %esp,%ebp
80100f83:	57                   	push   %edi
80100f84:	56                   	push   %esi
80100f85:	53                   	push   %ebx
80100f86:	83 ec 28             	sub    $0x28,%esp
80100f89:	8b 5d 08             	mov    0x8(%ebp),%ebx
  struct file ff;

  acquire(&ftable.lock);
80100f8c:	68 60 ef 10 80       	push   $0x8010ef60
80100f91:	e8 4a 39 00 00       	call   801048e0 <acquire>
  if(f->ref < 1)
80100f96:	8b 43 04             	mov    0x4(%ebx),%eax
80100f99:	83 c4 10             	add    $0x10,%esp
80100f9c:	85 c0                	test   %eax,%eax
80100f9e:	0f 8e a8 00 00 00    	jle    8010104c <fileclose+0xcc>
    panic("fileclose");
  if(--f->ref > 0){
80100fa4:	83 e8 01             	sub    $0x1,%eax
80100fa7:	89 43 04             	mov    %eax,0x4(%ebx)
80100faa:	75 44                	jne    80100ff0 <fileclose+0x70>
    release(&ftable.lock);
    return;
  }
  ff = *f;
80100fac:	8b 43 0c             	mov    0xc(%ebx),%eax
  f->ref = 0;
  f->type = FD_NONE;
  release(&ftable.lock);
80100faf:	83 ec 0c             	sub    $0xc,%esp
  ff = *f;
80100fb2:	8b 33                	mov    (%ebx),%esi
  f->type = FD_NONE;
80100fb4:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  ff = *f;
80100fba:	0f b6 7b 09          	movzbl 0x9(%ebx),%edi
80100fbe:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80100fc1:	8b 43 10             	mov    0x10(%ebx),%eax
80100fc4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  release(&ftable.lock);
80100fc7:	68 60 ef 10 80       	push   $0x8010ef60
80100fcc:	e8 af 38 00 00       	call   80104880 <release>

  if(ff.type == FD_PIPE)
80100fd1:	83 c4 10             	add    $0x10,%esp
80100fd4:	83 fe 01             	cmp    $0x1,%esi
80100fd7:	74 57                	je     80101030 <fileclose+0xb0>
    pipeclose(ff.pipe, ff.writable);
  else if(ff.type == FD_INODE){
80100fd9:	83 fe 02             	cmp    $0x2,%esi
80100fdc:	74 2a                	je     80101008 <fileclose+0x88>
    begin_op();
    iput(ff.ip);
    end_op();
  }
}
80100fde:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100fe1:	5b                   	pop    %ebx
80100fe2:	5e                   	pop    %esi
80100fe3:	5f                   	pop    %edi
80100fe4:	5d                   	pop    %ebp
80100fe5:	c3                   	ret
80100fe6:	66 90                	xchg   %ax,%ax
80100fe8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100fef:	00 
    release(&ftable.lock);
80100ff0:	c7 45 08 60 ef 10 80 	movl   $0x8010ef60,0x8(%ebp)
}
80100ff7:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100ffa:	5b                   	pop    %ebx
80100ffb:	5e                   	pop    %esi
80100ffc:	5f                   	pop    %edi
80100ffd:	5d                   	pop    %ebp
    release(&ftable.lock);
80100ffe:	e9 7d 38 00 00       	jmp    80104880 <release>
80101003:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    begin_op();
80101008:	e8 d3 1f 00 00       	call   80102fe0 <begin_op>
    iput(ff.ip);
8010100d:	83 ec 0c             	sub    $0xc,%esp
80101010:	ff 75 e0             	push   -0x20(%ebp)
80101013:	e8 78 0a 00 00       	call   80101a90 <iput>
    end_op();
80101018:	83 c4 10             	add    $0x10,%esp
}
8010101b:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010101e:	5b                   	pop    %ebx
8010101f:	5e                   	pop    %esi
80101020:	5f                   	pop    %edi
80101021:	5d                   	pop    %ebp
    end_op();
80101022:	e9 29 20 00 00       	jmp    80103050 <end_op>
80101027:	90                   	nop
80101028:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010102f:	00 
    pipeclose(ff.pipe, ff.writable);
80101030:	89 f8                	mov    %edi,%eax
80101032:	83 ec 08             	sub    $0x8,%esp
80101035:	0f be c0             	movsbl %al,%eax
80101038:	50                   	push   %eax
80101039:	ff 75 e4             	push   -0x1c(%ebp)
8010103c:	e8 2f 27 00 00       	call   80103770 <pipeclose>
80101041:	83 c4 10             	add    $0x10,%esp
}
80101044:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101047:	5b                   	pop    %ebx
80101048:	5e                   	pop    %esi
80101049:	5f                   	pop    %edi
8010104a:	5d                   	pop    %ebp
8010104b:	c3                   	ret
    panic("fileclose");
8010104c:	83 ec 0c             	sub    $0xc,%esp
8010104f:	68 cb 75 10 80       	push   $0x801075cb
80101054:	e8 47 f3 ff ff       	call   801003a0 <panic>
80101059:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80101060 <filestat>:

// Get metadata about file f.
int
filestat(struct file *f, struct stat *st)
{
80101060:	55                   	push   %ebp
80101061:	89 e5                	mov    %esp,%ebp
80101063:	53                   	push   %ebx
80101064:	83 ec 04             	sub    $0x4,%esp
80101067:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(f->type == FD_INODE){
8010106a:	83 3b 02             	cmpl   $0x2,(%ebx)
8010106d:	75 31                	jne    801010a0 <filestat+0x40>
    ilock(f->ip);
8010106f:	83 ec 0c             	sub    $0xc,%esp
80101072:	ff 73 10             	push   0x10(%ebx)
80101075:	e8 c6 08 00 00       	call   80101940 <ilock>
    stati(f->ip, st);
8010107a:	58                   	pop    %eax
8010107b:	5a                   	pop    %edx
8010107c:	ff 75 0c             	push   0xc(%ebp)
8010107f:	ff 73 10             	push   0x10(%ebx)
80101082:	e8 c9 0b 00 00       	call   80101c50 <stati>
    iunlock(f->ip);
80101087:	59                   	pop    %ecx
80101088:	ff 73 10             	push   0x10(%ebx)
8010108b:	e8 b0 09 00 00       	call   80101a40 <iunlock>
    return 0;
  }
  return -1;
}
80101090:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    return 0;
80101093:	83 c4 10             	add    $0x10,%esp
80101096:	31 c0                	xor    %eax,%eax
}
80101098:	c9                   	leave
80101099:	c3                   	ret
8010109a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
801010a0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  return -1;
801010a3:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
801010a8:	c9                   	leave
801010a9:	c3                   	ret
801010aa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

801010b0 <fileread>:

// Read from file f.
int
fileread(struct file *f, char *addr, int n)
{
801010b0:	55                   	push   %ebp
801010b1:	89 e5                	mov    %esp,%ebp
801010b3:	57                   	push   %edi
801010b4:	56                   	push   %esi
801010b5:	53                   	push   %ebx
801010b6:	83 ec 0c             	sub    $0xc,%esp
801010b9:	8b 5d 08             	mov    0x8(%ebp),%ebx
801010bc:	8b 75 0c             	mov    0xc(%ebp),%esi
801010bf:	8b 7d 10             	mov    0x10(%ebp),%edi
  int r;

  if(f->readable == 0)
801010c2:	80 7b 08 00          	cmpb   $0x0,0x8(%ebx)
801010c6:	74 60                	je     80101128 <fileread+0x78>
    return -1;
  if(f->type == FD_PIPE)
801010c8:	8b 03                	mov    (%ebx),%eax
801010ca:	83 f8 01             	cmp    $0x1,%eax
801010cd:	74 41                	je     80101110 <fileread+0x60>
    return piperead(f->pipe, addr, n);
  if(f->type == FD_INODE){
801010cf:	83 f8 02             	cmp    $0x2,%eax
801010d2:	75 5b                	jne    8010112f <fileread+0x7f>
    ilock(f->ip);
801010d4:	83 ec 0c             	sub    $0xc,%esp
801010d7:	ff 73 10             	push   0x10(%ebx)
801010da:	e8 61 08 00 00       	call   80101940 <ilock>
    if((r = readi(f->ip, addr, f->off, n)) > 0)
801010df:	57                   	push   %edi
801010e0:	ff 73 14             	push   0x14(%ebx)
801010e3:	56                   	push   %esi
801010e4:	ff 73 10             	push   0x10(%ebx)
801010e7:	e8 94 0b 00 00       	call   80101c80 <readi>
801010ec:	83 c4 20             	add    $0x20,%esp
801010ef:	89 c6                	mov    %eax,%esi
801010f1:	85 c0                	test   %eax,%eax
801010f3:	7e 03                	jle    801010f8 <fileread+0x48>
      f->off += r;
801010f5:	01 43 14             	add    %eax,0x14(%ebx)
    iunlock(f->ip);
801010f8:	83 ec 0c             	sub    $0xc,%esp
801010fb:	ff 73 10             	push   0x10(%ebx)
801010fe:	e8 3d 09 00 00       	call   80101a40 <iunlock>
    return r;
80101103:	83 c4 10             	add    $0x10,%esp
  }
  panic("fileread");
}
80101106:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101109:	89 f0                	mov    %esi,%eax
8010110b:	5b                   	pop    %ebx
8010110c:	5e                   	pop    %esi
8010110d:	5f                   	pop    %edi
8010110e:	5d                   	pop    %ebp
8010110f:	c3                   	ret
    return piperead(f->pipe, addr, n);
80101110:	8b 43 0c             	mov    0xc(%ebx),%eax
80101113:	89 45 08             	mov    %eax,0x8(%ebp)
}
80101116:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101119:	5b                   	pop    %ebx
8010111a:	5e                   	pop    %esi
8010111b:	5f                   	pop    %edi
8010111c:	5d                   	pop    %ebp
    return piperead(f->pipe, addr, n);
8010111d:	e9 fe 27 00 00       	jmp    80103920 <piperead>
80101122:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return -1;
80101128:	be ff ff ff ff       	mov    $0xffffffff,%esi
8010112d:	eb d7                	jmp    80101106 <fileread+0x56>
  panic("fileread");
8010112f:	83 ec 0c             	sub    $0xc,%esp
80101132:	68 d5 75 10 80       	push   $0x801075d5
80101137:	e8 64 f2 ff ff       	call   801003a0 <panic>
8010113c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80101140 <filewrite>:

//PAGEBREAK!
// Write to file f.
int
filewrite(struct file *f, char *addr, int n)
{
80101140:	55                   	push   %ebp
80101141:	89 e5                	mov    %esp,%ebp
80101143:	57                   	push   %edi
80101144:	56                   	push   %esi
80101145:	53                   	push   %ebx
80101146:	83 ec 1c             	sub    $0x1c,%esp
80101149:	8b 45 0c             	mov    0xc(%ebp),%eax
8010114c:	8b 7d 08             	mov    0x8(%ebp),%edi
8010114f:	89 45 dc             	mov    %eax,-0x24(%ebp)
80101152:	8b 45 10             	mov    0x10(%ebp),%eax
80101155:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  int r;

  if(f->writable == 0)
80101158:	80 7f 09 00          	cmpb   $0x0,0x9(%edi)
8010115c:	0f 84 b3 00 00 00    	je     80101215 <filewrite+0xd5>
    return -1;
  if(f->type == FD_PIPE)
80101162:	8b 17                	mov    (%edi),%edx
80101164:	83 fa 01             	cmp    $0x1,%edx
80101167:	0f 84 b7 00 00 00    	je     80101224 <filewrite+0xe4>
    return pipewrite(f->pipe, addr, n);
  if(f->type == FD_INODE){
8010116d:	83 fa 02             	cmp    $0x2,%edx
80101170:	0f 85 c0 00 00 00    	jne    80101236 <filewrite+0xf6>
    // and 2 blocks of slop for non-aligned writes.
    // this really belongs lower down, since writei()
    // might be writing a device like the console.
    int max = ((MAXOPBLOCKS-1-1-2) / 2) * 512;
    int i = 0;
    while(i < n){
80101176:	8b 55 e4             	mov    -0x1c(%ebp),%edx
    int i = 0;
80101179:	31 f6                	xor    %esi,%esi
    while(i < n){
8010117b:	85 d2                	test   %edx,%edx
8010117d:	7f 2e                	jg     801011ad <filewrite+0x6d>
8010117f:	e9 8c 00 00 00       	jmp    80101210 <filewrite+0xd0>
80101184:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        n1 = max;

      begin_op();
      ilock(f->ip);
      if ((r = writei(f->ip, addr + i, f->off, n1)) > 0)
        f->off += r;
80101188:	01 47 14             	add    %eax,0x14(%edi)
      iunlock(f->ip);
8010118b:	83 ec 0c             	sub    $0xc,%esp
        f->off += r;
8010118e:	89 45 e0             	mov    %eax,-0x20(%ebp)
      iunlock(f->ip);
80101191:	51                   	push   %ecx
80101192:	e8 a9 08 00 00       	call   80101a40 <iunlock>
      end_op();
80101197:	e8 b4 1e 00 00       	call   80103050 <end_op>

      if(r < 0)
        break;
      if(r != n1)
8010119c:	8b 45 e0             	mov    -0x20(%ebp),%eax
8010119f:	83 c4 10             	add    $0x10,%esp
801011a2:	39 d8                	cmp    %ebx,%eax
801011a4:	75 5d                	jne    80101203 <filewrite+0xc3>
        panic("short filewrite");
      i += r;
801011a6:	01 c6                	add    %eax,%esi
    while(i < n){
801011a8:	39 75 e4             	cmp    %esi,-0x1c(%ebp)
801011ab:	7e 63                	jle    80101210 <filewrite+0xd0>
      int n1 = n - i;
801011ad:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
      if(n1 > max)
801011b0:	b8 00 06 00 00       	mov    $0x600,%eax
      int n1 = n - i;
801011b5:	29 f3                	sub    %esi,%ebx
      if(n1 > max)
801011b7:	39 c3                	cmp    %eax,%ebx
801011b9:	0f 4f d8             	cmovg  %eax,%ebx
      begin_op();
801011bc:	e8 1f 1e 00 00       	call   80102fe0 <begin_op>
      ilock(f->ip);
801011c1:	83 ec 0c             	sub    $0xc,%esp
801011c4:	ff 77 10             	push   0x10(%edi)
801011c7:	e8 74 07 00 00       	call   80101940 <ilock>
      if ((r = writei(f->ip, addr + i, f->off, n1)) > 0)
801011cc:	53                   	push   %ebx
801011cd:	ff 77 14             	push   0x14(%edi)
801011d0:	8b 45 dc             	mov    -0x24(%ebp),%eax
801011d3:	01 f0                	add    %esi,%eax
801011d5:	50                   	push   %eax
801011d6:	ff 77 10             	push   0x10(%edi)
801011d9:	e8 a2 0b 00 00       	call   80101d80 <writei>
      iunlock(f->ip);
801011de:	8b 4f 10             	mov    0x10(%edi),%ecx
      if ((r = writei(f->ip, addr + i, f->off, n1)) > 0)
801011e1:	83 c4 20             	add    $0x20,%esp
801011e4:	85 c0                	test   %eax,%eax
801011e6:	7f a0                	jg     80101188 <filewrite+0x48>
      iunlock(f->ip);
801011e8:	83 ec 0c             	sub    $0xc,%esp
801011eb:	89 45 e0             	mov    %eax,-0x20(%ebp)
801011ee:	51                   	push   %ecx
801011ef:	e8 4c 08 00 00       	call   80101a40 <iunlock>
      end_op();
801011f4:	e8 57 1e 00 00       	call   80103050 <end_op>
      if(r < 0)
801011f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
801011fc:	83 c4 10             	add    $0x10,%esp
801011ff:	85 c0                	test   %eax,%eax
80101201:	75 0d                	jne    80101210 <filewrite+0xd0>
        panic("short filewrite");
80101203:	83 ec 0c             	sub    $0xc,%esp
80101206:	68 de 75 10 80       	push   $0x801075de
8010120b:	e8 90 f1 ff ff       	call   801003a0 <panic>
    }
    return i == n ? n : -1;
80101210:	39 75 e4             	cmp    %esi,-0x1c(%ebp)
80101213:	74 05                	je     8010121a <filewrite+0xda>
    return -1;
80101215:	be ff ff ff ff       	mov    $0xffffffff,%esi
  }
  panic("filewrite");
}
8010121a:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010121d:	89 f0                	mov    %esi,%eax
8010121f:	5b                   	pop    %ebx
80101220:	5e                   	pop    %esi
80101221:	5f                   	pop    %edi
80101222:	5d                   	pop    %ebp
80101223:	c3                   	ret
    return pipewrite(f->pipe, addr, n);
80101224:	8b 47 0c             	mov    0xc(%edi),%eax
80101227:	89 45 08             	mov    %eax,0x8(%ebp)
}
8010122a:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010122d:	5b                   	pop    %ebx
8010122e:	5e                   	pop    %esi
8010122f:	5f                   	pop    %edi
80101230:	5d                   	pop    %ebp
    return pipewrite(f->pipe, addr, n);
80101231:	e9 da 25 00 00       	jmp    80103810 <pipewrite>
  panic("filewrite");
80101236:	83 ec 0c             	sub    $0xc,%esp
80101239:	68 e4 75 10 80       	push   $0x801075e4
8010123e:	e8 5d f1 ff ff       	call   801003a0 <panic>
80101243:	66 90                	xchg   %ax,%ax
80101245:	66 90                	xchg   %ax,%ax
80101247:	66 90                	xchg   %ax,%ax
80101249:	66 90                	xchg   %ax,%ax
8010124b:	66 90                	xchg   %ax,%ax
8010124d:	66 90                	xchg   %ax,%ax
8010124f:	90                   	nop

80101250 <iget>:
// Find the inode with number inum on device dev
// and return the in-memory copy. Does not lock
// the inode and does not read it from disk.
static struct inode*
iget(uint dev, uint inum)
{
80101250:	55                   	push   %ebp
80101251:	89 e5                	mov    %esp,%ebp
80101253:	57                   	push   %edi
80101254:	89 d7                	mov    %edx,%edi
80101256:	56                   	push   %esi
  struct inode *ip, *empty;

  acquire(&icache.lock);

  // Is the inode already cached?
  empty = 0;
80101257:	31 f6                	xor    %esi,%esi
{
80101259:	53                   	push   %ebx
8010125a:	89 c3                	mov    %eax,%ebx
8010125c:	83 ec 28             	sub    $0x28,%esp
  acquire(&icache.lock);
8010125f:	68 60 f9 10 80       	push   $0x8010f960
80101264:	e8 77 36 00 00       	call   801048e0 <acquire>
80101269:	83 c4 10             	add    $0x10,%esp
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
8010126c:	b8 94 f9 10 80       	mov    $0x8010f994,%eax
80101271:	eb 19                	jmp    8010128c <iget+0x3c>
80101273:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
80101278:	39 18                	cmp    %ebx,(%eax)
8010127a:	0f 84 b0 00 00 00    	je     80101330 <iget+0xe0>
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
80101280:	05 90 00 00 00       	add    $0x90,%eax
80101285:	3d b4 15 11 80       	cmp    $0x801115b4,%eax
8010128a:	74 24                	je     801012b0 <iget+0x60>
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
8010128c:	8b 50 08             	mov    0x8(%eax),%edx
8010128f:	85 d2                	test   %edx,%edx
80101291:	7f e5                	jg     80101278 <iget+0x28>
      ip->ref++;
      release(&icache.lock);
      return ip;
    }
    if(empty == 0 && ip->ref == 0)    // Remember empty slot.
80101293:	89 c1                	mov    %eax,%ecx
80101295:	85 f6                	test   %esi,%esi
80101297:	75 4f                	jne    801012e8 <iget+0x98>
80101299:	85 d2                	test   %edx,%edx
8010129b:	0f 85 be 00 00 00    	jne    8010135f <iget+0x10f>
      empty = ip;
801012a1:	89 c6                	mov    %eax,%esi
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
801012a3:	05 90 00 00 00       	add    $0x90,%eax
801012a8:	3d b4 15 11 80       	cmp    $0x801115b4,%eax
801012ad:	75 dd                	jne    8010128c <iget+0x3c>
801012af:	90                   	nop
  }

  // Recycle an inode cache entry.
  if(empty == 0)
801012b0:	85 f6                	test   %esi,%esi
801012b2:	0f 84 c3 00 00 00    	je     8010137b <iget+0x12b>
  ip = empty;
  ip->dev = dev;
  ip->inum = inum;
  ip->ref = 1;
  ip->valid = 0;
  release(&icache.lock);
801012b8:	83 ec 0c             	sub    $0xc,%esp
  ip->dev = dev;
801012bb:	89 1e                	mov    %ebx,(%esi)
  ip->inum = inum;
801012bd:	89 7e 04             	mov    %edi,0x4(%esi)
  ip->ref = 1;
801012c0:	c7 46 08 01 00 00 00 	movl   $0x1,0x8(%esi)
  ip->valid = 0;
801012c7:	c7 46 4c 00 00 00 00 	movl   $0x0,0x4c(%esi)
  release(&icache.lock);
801012ce:	68 60 f9 10 80       	push   $0x8010f960
801012d3:	e8 a8 35 00 00       	call   80104880 <release>

  return ip;
801012d8:	83 c4 10             	add    $0x10,%esp
}
801012db:	8d 65 f4             	lea    -0xc(%ebp),%esp
801012de:	89 f0                	mov    %esi,%eax
801012e0:	5b                   	pop    %ebx
801012e1:	5e                   	pop    %esi
801012e2:	5f                   	pop    %edi
801012e3:	5d                   	pop    %ebp
801012e4:	c3                   	ret
801012e5:	8d 76 00             	lea    0x0(%esi),%esi
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
801012e8:	05 90 00 00 00       	add    $0x90,%eax
801012ed:	3d b4 15 11 80       	cmp    $0x801115b4,%eax
801012f2:	74 c4                	je     801012b8 <iget+0x68>
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
801012f4:	8b 50 08             	mov    0x8(%eax),%edx
801012f7:	85 d2                	test   %edx,%edx
801012f9:	0f 8f 79 ff ff ff    	jg     80101278 <iget+0x28>
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
801012ff:	8d 81 20 01 00 00    	lea    0x120(%ecx),%eax
80101305:	81 f9 94 14 11 80    	cmp    $0x80111494,%ecx
8010130b:	74 a3                	je     801012b0 <iget+0x60>
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
8010130d:	8b 50 08             	mov    0x8(%eax),%edx
80101310:	85 d2                	test   %edx,%edx
80101312:	0f 8f 60 ff ff ff    	jg     80101278 <iget+0x28>
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
80101318:	89 c1                	mov    %eax,%ecx
8010131a:	05 90 00 00 00       	add    $0x90,%eax
8010131f:	3d b4 15 11 80       	cmp    $0x801115b4,%eax
80101324:	75 ce                	jne    801012f4 <iget+0xa4>
80101326:	eb 90                	jmp    801012b8 <iget+0x68>
80101328:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010132f:	00 
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
80101330:	39 78 04             	cmp    %edi,0x4(%eax)
80101333:	0f 85 47 ff ff ff    	jne    80101280 <iget+0x30>
      release(&icache.lock);
80101339:	83 ec 0c             	sub    $0xc,%esp
      ip->ref++;
8010133c:	83 c2 01             	add    $0x1,%edx
8010133f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80101342:	89 50 08             	mov    %edx,0x8(%eax)
      release(&icache.lock);
80101345:	68 60 f9 10 80       	push   $0x8010f960
8010134a:	e8 31 35 00 00       	call   80104880 <release>
      return ip;
8010134f:	8b 75 e4             	mov    -0x1c(%ebp),%esi
80101352:	83 c4 10             	add    $0x10,%esp
}
80101355:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101358:	5b                   	pop    %ebx
80101359:	89 f0                	mov    %esi,%eax
8010135b:	5e                   	pop    %esi
8010135c:	5f                   	pop    %edi
8010135d:	5d                   	pop    %ebp
8010135e:	c3                   	ret
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
8010135f:	05 90 00 00 00       	add    $0x90,%eax
80101364:	3d b4 15 11 80       	cmp    $0x801115b4,%eax
80101369:	74 10                	je     8010137b <iget+0x12b>
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
8010136b:	8b 50 08             	mov    0x8(%eax),%edx
8010136e:	85 d2                	test   %edx,%edx
80101370:	0f 8f 02 ff ff ff    	jg     80101278 <iget+0x28>
80101376:	e9 1e ff ff ff       	jmp    80101299 <iget+0x49>
    panic("iget: no inodes");
8010137b:	83 ec 0c             	sub    $0xc,%esp
8010137e:	68 ee 75 10 80       	push   $0x801075ee
80101383:	e8 18 f0 ff ff       	call   801003a0 <panic>
80101388:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010138f:	00 

80101390 <bfree>:
{
80101390:	55                   	push   %ebp
80101391:	89 e5                	mov    %esp,%ebp
80101393:	57                   	push   %edi
80101394:	56                   	push   %esi
80101395:	89 c6                	mov    %eax,%esi
80101397:	53                   	push   %ebx
80101398:	89 d3                	mov    %edx,%ebx
8010139a:	83 ec 44             	sub    $0x44,%esp
  bp = bread(dev, 1);
8010139d:	6a 01                	push   $0x1
8010139f:	50                   	push   %eax
801013a0:	e8 2b ed ff ff       	call   801000d0 <bread>
  memmove(sb, bp->data, sizeof(*sb));
801013a5:	83 c4 0c             	add    $0xc,%esp
  bp = bread(dev, 1);
801013a8:	89 c7                	mov    %eax,%edi
  memmove(sb, bp->data, sizeof(*sb));
801013aa:	83 c0 5c             	add    $0x5c,%eax
801013ad:	6a 2c                	push   $0x2c
801013af:	50                   	push   %eax
801013b0:	8d 45 bc             	lea    -0x44(%ebp),%eax
801013b3:	50                   	push   %eax
801013b4:	e8 d7 36 00 00       	call   80104a90 <memmove>
  brelse(bp);
801013b9:	89 3c 24             	mov    %edi,(%esp)
801013bc:	e8 3f ee ff ff       	call   80100200 <brelse>
  bp = bread(dev, BBLOCK(b, sb));
801013c1:	5a                   	pop    %edx
801013c2:	59                   	pop    %ecx
801013c3:	31 d2                	xor    %edx,%edx
801013c5:	8b 4d e0             	mov    -0x20(%ebp),%ecx
  uint global_start = sb.logstart + sb.nlog;
801013c8:	8b 45 cc             	mov    -0x34(%ebp),%eax
801013cb:	03 45 d0             	add    -0x30(%ebp),%eax
  bp = bread(dev, BBLOCK(b, sb));
801013ce:	29 c3                	sub    %eax,%ebx
801013d0:	c1 e9 03             	shr    $0x3,%ecx
801013d3:	01 c1                	add    %eax,%ecx
801013d5:	89 d8                	mov    %ebx,%eax
801013d7:	f7 75 dc             	divl   -0x24(%ebp)
801013da:	89 d8                	mov    %ebx,%eax
801013dc:	29 d0                	sub    %edx,%eax
801013de:	01 c1                	add    %eax,%ecx
801013e0:	51                   	push   %ecx
801013e1:	56                   	push   %esi
801013e2:	e8 e9 ec ff ff       	call   801000d0 <bread>
  bi = (b - global_start) % sb.bpg;
801013e7:	31 d2                	xor    %edx,%edx
  if((bp->data[bi/8] & m) == 0)
801013e9:	83 c4 10             	add    $0x10,%esp
  bp = bread(dev, BBLOCK(b, sb));
801013ec:	89 c6                	mov    %eax,%esi
  bi = (b - global_start) % sb.bpg;
801013ee:	89 d8                	mov    %ebx,%eax
801013f0:	f7 75 dc             	divl   -0x24(%ebp)
  m = 1 << (bi % 8);
801013f3:	b8 01 00 00 00       	mov    $0x1,%eax
801013f8:	89 d1                	mov    %edx,%ecx
801013fa:	83 e1 07             	and    $0x7,%ecx
801013fd:	d3 e0                	shl    %cl,%eax
  if((bp->data[bi/8] & m) == 0)
801013ff:	85 d2                	test   %edx,%edx
80101401:	8d 4a 07             	lea    0x7(%edx),%ecx
80101404:	0f 49 ca             	cmovns %edx,%ecx
80101407:	c1 f9 03             	sar    $0x3,%ecx
8010140a:	0f b6 5c 0e 5c       	movzbl 0x5c(%esi,%ecx,1),%ebx
8010140f:	85 c3                	test   %eax,%ebx
80101411:	74 24                	je     80101437 <bfree+0xa7>
  bp->data[bi/8] &= ~m;  // Clear the bit
80101413:	f7 d0                	not    %eax
  log_write(bp);
80101415:	83 ec 0c             	sub    $0xc,%esp
  bp->data[bi/8] &= ~m;  // Clear the bit
80101418:	21 d8                	and    %ebx,%eax
8010141a:	88 44 0e 5c          	mov    %al,0x5c(%esi,%ecx,1)
  log_write(bp);
8010141e:	56                   	push   %esi
8010141f:	e8 9c 1d 00 00       	call   801031c0 <log_write>
  brelse(bp);
80101424:	89 34 24             	mov    %esi,(%esp)
80101427:	e8 d4 ed ff ff       	call   80100200 <brelse>
}
8010142c:	83 c4 10             	add    $0x10,%esp
8010142f:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101432:	5b                   	pop    %ebx
80101433:	5e                   	pop    %esi
80101434:	5f                   	pop    %edi
80101435:	5d                   	pop    %ebp
80101436:	c3                   	ret
    panic("freeing free block");
80101437:	83 ec 0c             	sub    $0xc,%esp
8010143a:	68 fe 75 10 80       	push   $0x801075fe
8010143f:	e8 5c ef ff ff       	call   801003a0 <panic>
80101444:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80101448:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010144f:	00 

80101450 <balloc>:
{
80101450:	55                   	push   %ebp
80101451:	89 e5                	mov    %esp,%ebp
80101453:	57                   	push   %edi
80101454:	56                   	push   %esi
80101455:	53                   	push   %ebx
80101456:	83 ec 64             	sub    $0x64,%esp
80101459:	89 45 ac             	mov    %eax,-0x54(%ebp)
  bp = bread(dev, 1);
8010145c:	6a 01                	push   $0x1
8010145e:	50                   	push   %eax
8010145f:	e8 6c ec ff ff       	call   801000d0 <bread>
  memmove(sb, bp->data, sizeof(*sb));
80101464:	83 c4 0c             	add    $0xc,%esp
  bp = bread(dev, 1);
80101467:	89 c3                	mov    %eax,%ebx
  memmove(sb, bp->data, sizeof(*sb));
80101469:	83 c0 5c             	add    $0x5c,%eax
8010146c:	6a 2c                	push   $0x2c
8010146e:	50                   	push   %eax
8010146f:	8d 45 bc             	lea    -0x44(%ebp),%eax
80101472:	50                   	push   %eax
80101473:	e8 18 36 00 00       	call   80104a90 <memmove>
  brelse(bp);
80101478:	89 1c 24             	mov    %ebx,(%esp)
8010147b:	e8 80 ed ff ff       	call   80100200 <brelse>
  for(g = 0; g < sb.ngroups; g++) {
80101480:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
80101483:	83 c4 10             	add    $0x10,%esp
80101486:	85 db                	test   %ebx,%ebx
80101488:	0f 84 f4 00 00 00    	je     80101582 <balloc+0x132>
  uint global_start = sb.logstart + sb.nlog;
8010148e:	8b 45 cc             	mov    -0x34(%ebp),%eax
80101491:	03 45 d0             	add    -0x30(%ebp),%eax
  for(g = 0; g < sb.ngroups; g++) {
80101494:	c7 45 b0 00 00 00 00 	movl   $0x0,-0x50(%ebp)
  uint global_start = sb.logstart + sb.nlog;
8010149b:	89 c6                	mov    %eax,%esi
  uint bpg = sb.bpg;
8010149d:	8b 45 dc             	mov    -0x24(%ebp),%eax
801014a0:	89 45 b4             	mov    %eax,-0x4c(%ebp)
  uint inode_blocks_per_group = ipg / IPB; 
801014a3:	8b 45 e0             	mov    -0x20(%ebp),%eax
801014a6:	c1 e8 03             	shr    $0x3,%eax
801014a9:	89 45 a4             	mov    %eax,-0x5c(%ebp)
    uint bmap_block = group_start + inode_blocks_per_group;
801014ac:	8b 45 a4             	mov    -0x5c(%ebp),%eax
    bp = bread(dev, bmap_block);
801014af:	83 ec 08             	sub    $0x8,%esp
    uint bmap_block = group_start + inode_blocks_per_group;
801014b2:	01 f0                	add    %esi,%eax
    bp = bread(dev, bmap_block);
801014b4:	50                   	push   %eax
801014b5:	ff 75 ac             	push   -0x54(%ebp)
801014b8:	e8 13 ec ff ff       	call   801000d0 <bread>
    for(bi = 0; bi < BPB && bi < bpg; bi++) {
801014bd:	8b 4d b4             	mov    -0x4c(%ebp),%ecx
801014c0:	83 c4 10             	add    $0x10,%esp
    bp = bread(dev, bmap_block);
801014c3:	89 c7                	mov    %eax,%edi
    for(bi = 0; bi < BPB && bi < bpg; bi++) {
801014c5:	85 c9                	test   %ecx,%ecx
801014c7:	0f 84 96 00 00 00    	je     80101563 <balloc+0x113>
801014cd:	89 75 a8             	mov    %esi,-0x58(%ebp)
801014d0:	31 db                	xor    %ebx,%ebx
801014d2:	eb 14                	jmp    801014e8 <balloc+0x98>
801014d4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
801014d8:	83 c3 01             	add    $0x1,%ebx
801014db:	81 fb 00 10 00 00    	cmp    $0x1000,%ebx
801014e1:	74 7d                	je     80101560 <balloc+0x110>
801014e3:	3b 5d b4             	cmp    -0x4c(%ebp),%ebx
801014e6:	73 78                	jae    80101560 <balloc+0x110>
      m = 1 << (bi % 8);
801014e8:	89 d9                	mov    %ebx,%ecx
      if((bp->data[bi/8] & m) == 0){  // Is bit zero (free)?
801014ea:	89 da                	mov    %ebx,%edx
      m = 1 << (bi % 8);
801014ec:	b8 01 00 00 00       	mov    $0x1,%eax
801014f1:	83 e1 07             	and    $0x7,%ecx
      if((bp->data[bi/8] & m) == 0){  // Is bit zero (free)?
801014f4:	c1 fa 03             	sar    $0x3,%edx
      m = 1 << (bi % 8);
801014f7:	d3 e0                	shl    %cl,%eax
      if((bp->data[bi/8] & m) == 0){  // Is bit zero (free)?
801014f9:	0f b6 74 17 5c       	movzbl 0x5c(%edi,%edx,1),%esi
      m = 1 << (bi % 8);
801014fe:	89 c1                	mov    %eax,%ecx
      if((bp->data[bi/8] & m) == 0){  // Is bit zero (free)?
80101500:	89 f0                	mov    %esi,%eax
80101502:	85 ce                	test   %ecx,%esi
80101504:	75 d2                	jne    801014d8 <balloc+0x88>
        log_write(bp);
80101506:	83 ec 0c             	sub    $0xc,%esp
        bp->data[bi/8] |= m;  // Mark used
80101509:	09 c8                	or     %ecx,%eax
        uint abs_block = group_start + bi;
8010150b:	03 5d a8             	add    -0x58(%ebp),%ebx
        bp->data[bi/8] |= m;  // Mark used
8010150e:	88 44 17 5c          	mov    %al,0x5c(%edi,%edx,1)
        log_write(bp);
80101512:	57                   	push   %edi
80101513:	e8 a8 1c 00 00       	call   801031c0 <log_write>
        brelse(bp);
80101518:	89 3c 24             	mov    %edi,(%esp)
8010151b:	e8 e0 ec ff ff       	call   80100200 <brelse>
        bp = bread(dev, abs_block);
80101520:	58                   	pop    %eax
80101521:	5a                   	pop    %edx
80101522:	53                   	push   %ebx
80101523:	ff 75 ac             	push   -0x54(%ebp)
80101526:	e8 a5 eb ff ff       	call   801000d0 <bread>
        memset(bp->data, 0, BSIZE);
8010152b:	83 c4 0c             	add    $0xc,%esp
        bp = bread(dev, abs_block);
8010152e:	89 c6                	mov    %eax,%esi
        memset(bp->data, 0, BSIZE);
80101530:	8d 40 5c             	lea    0x5c(%eax),%eax
80101533:	68 00 02 00 00       	push   $0x200
80101538:	6a 00                	push   $0x0
8010153a:	50                   	push   %eax
8010153b:	e8 c0 34 00 00       	call   80104a00 <memset>
        log_write(bp);
80101540:	89 34 24             	mov    %esi,(%esp)
80101543:	e8 78 1c 00 00       	call   801031c0 <log_write>
        brelse(bp);
80101548:	89 34 24             	mov    %esi,(%esp)
8010154b:	e8 b0 ec ff ff       	call   80100200 <brelse>
        return abs_block;
80101550:	83 c4 10             	add    $0x10,%esp
}
80101553:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101556:	89 d8                	mov    %ebx,%eax
80101558:	5b                   	pop    %ebx
80101559:	5e                   	pop    %esi
8010155a:	5f                   	pop    %edi
8010155b:	5d                   	pop    %ebp
8010155c:	c3                   	ret
8010155d:	8d 76 00             	lea    0x0(%esi),%esi
80101560:	8b 75 a8             	mov    -0x58(%ebp),%esi
    brelse(bp);
80101563:	83 ec 0c             	sub    $0xc,%esp
80101566:	57                   	push   %edi
80101567:	e8 94 ec ff ff       	call   80100200 <brelse>
  for(g = 0; g < sb.ngroups; g++) {
8010156c:	83 45 b0 01          	addl   $0x1,-0x50(%ebp)
80101570:	03 75 b4             	add    -0x4c(%ebp),%esi
80101573:	83 c4 10             	add    $0x10,%esp
80101576:	8b 45 b0             	mov    -0x50(%ebp),%eax
80101579:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
8010157c:	0f 82 2a ff ff ff    	jb     801014ac <balloc+0x5c>
  cprintf("balloc: out of blocks");
80101582:	83 ec 0c             	sub    $0xc,%esp
  return 0;
80101585:	31 db                	xor    %ebx,%ebx
  cprintf("balloc: out of blocks");
80101587:	68 11 76 10 80       	push   $0x80107611
8010158c:	e8 3f f1 ff ff       	call   801006d0 <cprintf>
  return 0;
80101591:	83 c4 10             	add    $0x10,%esp
}
80101594:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101597:	89 d8                	mov    %ebx,%eax
80101599:	5b                   	pop    %ebx
8010159a:	5e                   	pop    %esi
8010159b:	5f                   	pop    %edi
8010159c:	5d                   	pop    %ebp
8010159d:	c3                   	ret
8010159e:	66 90                	xchg   %ax,%ax

801015a0 <bmap>:

// Return the disk block address of the nth block in inode ip.
// If there is no such block, bmap allocates one.
static uint
bmap(struct inode *ip, uint bn)
{
801015a0:	55                   	push   %ebp
801015a1:	89 c1                	mov    %eax,%ecx
801015a3:	89 e5                	mov    %esp,%ebp
801015a5:	53                   	push   %ebx
801015a6:	83 ec 14             	sub    $0x14,%esp
  uint addr, *a;
  struct buf *bp;

  if(bn < NDIRECT){
801015a9:	83 fa 0b             	cmp    $0xb,%edx
801015ac:	76 72                	jbe    80101620 <bmap+0x80>
    if((addr = ip->addrs[bn]) == 0)
      ip->addrs[bn] = addr = balloc(ip->dev);
    return addr;
  }
  bn -= NDIRECT;
801015ae:	83 ea 0c             	sub    $0xc,%edx

  if(bn < NINDIRECT){
801015b1:	83 fa 7f             	cmp    $0x7f,%edx
801015b4:	77 52                	ja     80101608 <bmap+0x68>
    // Load indirect block, allocating if necessary.
    if((addr = ip->addrs[NDIRECT]) == 0)
801015b6:	8b 80 8c 00 00 00    	mov    0x8c(%eax),%eax
801015bc:	85 c0                	test   %eax,%eax
801015be:	0f 84 bc 00 00 00    	je     80101680 <bmap+0xe0>
      ip->addrs[NDIRECT] = addr = balloc(ip->dev);
    bp = bread(ip->dev, addr);
801015c4:	83 ec 08             	sub    $0x8,%esp
801015c7:	89 55 f0             	mov    %edx,-0x10(%ebp)
801015ca:	50                   	push   %eax
801015cb:	ff 31                	push   (%ecx)
801015cd:	89 4d f4             	mov    %ecx,-0xc(%ebp)
801015d0:	e8 fb ea ff ff       	call   801000d0 <bread>
    a = (uint*)bp->data;
    if((addr = a[bn]) == 0){
801015d5:	8b 55 f0             	mov    -0x10(%ebp),%edx
801015d8:	83 c4 10             	add    $0x10,%esp
801015db:	8b 4d f4             	mov    -0xc(%ebp),%ecx
    bp = bread(ip->dev, addr);
801015de:	89 c3                	mov    %eax,%ebx
    if((addr = a[bn]) == 0){
801015e0:	8d 54 90 5c          	lea    0x5c(%eax,%edx,4),%edx
801015e4:	8b 02                	mov    (%edx),%eax
801015e6:	85 c0                	test   %eax,%eax
801015e8:	74 66                	je     80101650 <bmap+0xb0>
      a[bn] = addr = balloc(ip->dev);
      log_write(bp);
    }
    brelse(bp);
801015ea:	83 ec 0c             	sub    $0xc,%esp
801015ed:	89 45 f4             	mov    %eax,-0xc(%ebp)
801015f0:	53                   	push   %ebx
801015f1:	e8 0a ec ff ff       	call   80100200 <brelse>
    return addr;
801015f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
801015f9:	83 c4 10             	add    $0x10,%esp
  }

  //panic("bmap: out of range");
  cprintf("balloc: out of blocks\n"); 
  return 0;
}
801015fc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801015ff:	c9                   	leave
80101600:	c3                   	ret
80101601:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  cprintf("balloc: out of blocks\n"); 
80101608:	83 ec 0c             	sub    $0xc,%esp
8010160b:	68 27 76 10 80       	push   $0x80107627
80101610:	e8 bb f0 ff ff       	call   801006d0 <cprintf>
}
80101615:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  return 0;
80101618:	83 c4 10             	add    $0x10,%esp
8010161b:	31 c0                	xor    %eax,%eax
}
8010161d:	c9                   	leave
8010161e:	c3                   	ret
8010161f:	90                   	nop
    if((addr = ip->addrs[bn]) == 0)
80101620:	83 c2 14             	add    $0x14,%edx
80101623:	8b 44 90 0c          	mov    0xc(%eax,%edx,4),%eax
80101627:	85 c0                	test   %eax,%eax
80101629:	75 d1                	jne    801015fc <bmap+0x5c>
      ip->addrs[bn] = addr = balloc(ip->dev);
8010162b:	8b 01                	mov    (%ecx),%eax
8010162d:	89 55 f0             	mov    %edx,-0x10(%ebp)
80101630:	89 4d f4             	mov    %ecx,-0xc(%ebp)
80101633:	e8 18 fe ff ff       	call   80101450 <balloc>
80101638:	8b 4d f4             	mov    -0xc(%ebp),%ecx
8010163b:	8b 55 f0             	mov    -0x10(%ebp),%edx
8010163e:	89 44 91 0c          	mov    %eax,0xc(%ecx,%edx,4)
}
80101642:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80101645:	c9                   	leave
80101646:	c3                   	ret
80101647:	90                   	nop
80101648:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010164f:	00 
      a[bn] = addr = balloc(ip->dev);
80101650:	8b 01                	mov    (%ecx),%eax
80101652:	89 55 f4             	mov    %edx,-0xc(%ebp)
80101655:	e8 f6 fd ff ff       	call   80101450 <balloc>
8010165a:	8b 55 f4             	mov    -0xc(%ebp),%edx
      log_write(bp);
8010165d:	83 ec 0c             	sub    $0xc,%esp
      a[bn] = addr = balloc(ip->dev);
80101660:	89 45 f4             	mov    %eax,-0xc(%ebp)
80101663:	89 02                	mov    %eax,(%edx)
      log_write(bp);
80101665:	53                   	push   %ebx
80101666:	e8 55 1b 00 00       	call   801031c0 <log_write>
8010166b:	8b 45 f4             	mov    -0xc(%ebp),%eax
8010166e:	83 c4 10             	add    $0x10,%esp
80101671:	e9 74 ff ff ff       	jmp    801015ea <bmap+0x4a>
80101676:	66 90                	xchg   %ax,%ax
80101678:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010167f:	00 
      ip->addrs[NDIRECT] = addr = balloc(ip->dev);
80101680:	8b 01                	mov    (%ecx),%eax
80101682:	89 55 f0             	mov    %edx,-0x10(%ebp)
80101685:	89 4d f4             	mov    %ecx,-0xc(%ebp)
80101688:	e8 c3 fd ff ff       	call   80101450 <balloc>
8010168d:	8b 4d f4             	mov    -0xc(%ebp),%ecx
80101690:	8b 55 f0             	mov    -0x10(%ebp),%edx
80101693:	89 81 8c 00 00 00    	mov    %eax,0x8c(%ecx)
80101699:	e9 26 ff ff ff       	jmp    801015c4 <bmap+0x24>
8010169e:	66 90                	xchg   %ax,%ax

801016a0 <readsb>:
{
801016a0:	55                   	push   %ebp
801016a1:	89 e5                	mov    %esp,%ebp
801016a3:	56                   	push   %esi
801016a4:	53                   	push   %ebx
801016a5:	8b 75 0c             	mov    0xc(%ebp),%esi
  bp = bread(dev, 1);
801016a8:	83 ec 08             	sub    $0x8,%esp
801016ab:	6a 01                	push   $0x1
801016ad:	ff 75 08             	push   0x8(%ebp)
801016b0:	e8 1b ea ff ff       	call   801000d0 <bread>
  memmove(sb, bp->data, sizeof(*sb));
801016b5:	83 c4 0c             	add    $0xc,%esp
  bp = bread(dev, 1);
801016b8:	89 c3                	mov    %eax,%ebx
  memmove(sb, bp->data, sizeof(*sb));
801016ba:	8d 40 5c             	lea    0x5c(%eax),%eax
801016bd:	6a 2c                	push   $0x2c
801016bf:	50                   	push   %eax
801016c0:	56                   	push   %esi
801016c1:	e8 ca 33 00 00       	call   80104a90 <memmove>
  brelse(bp);
801016c6:	83 c4 10             	add    $0x10,%esp
801016c9:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
801016cc:	8d 65 f8             	lea    -0x8(%ebp),%esp
801016cf:	5b                   	pop    %ebx
801016d0:	5e                   	pop    %esi
801016d1:	5d                   	pop    %ebp
  brelse(bp);
801016d2:	e9 29 eb ff ff       	jmp    80100200 <brelse>
801016d7:	90                   	nop
801016d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801016df:	00 

801016e0 <iinit>:
{
801016e0:	55                   	push   %ebp
801016e1:	89 e5                	mov    %esp,%ebp
801016e3:	53                   	push   %ebx
801016e4:	bb a0 f9 10 80       	mov    $0x8010f9a0,%ebx
801016e9:	83 ec 0c             	sub    $0xc,%esp
  initlock(&icache.lock, "icache");
801016ec:	68 3e 76 10 80       	push   $0x8010763e
801016f1:	68 60 f9 10 80       	push   $0x8010f960
801016f6:	e8 c5 2f 00 00       	call   801046c0 <initlock>
  for(i = 0; i < NINODE; i++) {
801016fb:	83 c4 10             	add    $0x10,%esp
801016fe:	66 90                	xchg   %ax,%ax
    initsleeplock(&icache.inode[i].lock, "inode");
80101700:	83 ec 08             	sub    $0x8,%esp
80101703:	68 45 76 10 80       	push   $0x80107645
80101708:	53                   	push   %ebx
  for(i = 0; i < NINODE; i++) {
80101709:	81 c3 90 00 00 00    	add    $0x90,%ebx
    initsleeplock(&icache.inode[i].lock, "inode");
8010170f:	e8 6c 2e 00 00       	call   80104580 <initsleeplock>
  for(i = 0; i < NINODE; i++) {
80101714:	83 c4 10             	add    $0x10,%esp
80101717:	81 fb c0 15 11 80    	cmp    $0x801115c0,%ebx
8010171d:	75 e1                	jne    80101700 <iinit+0x20>
  bp = bread(dev, 1);
8010171f:	83 ec 08             	sub    $0x8,%esp
80101722:	6a 01                	push   $0x1
80101724:	ff 75 08             	push   0x8(%ebp)
80101727:	e8 a4 e9 ff ff       	call   801000d0 <bread>
  memmove(sb, bp->data, sizeof(*sb));
8010172c:	83 c4 0c             	add    $0xc,%esp
  bp = bread(dev, 1);
8010172f:	89 c3                	mov    %eax,%ebx
  memmove(sb, bp->data, sizeof(*sb));
80101731:	8d 40 5c             	lea    0x5c(%eax),%eax
80101734:	6a 2c                	push   $0x2c
80101736:	50                   	push   %eax
80101737:	68 c0 15 11 80       	push   $0x801115c0
8010173c:	e8 4f 33 00 00       	call   80104a90 <memmove>
  brelse(bp);
80101741:	89 1c 24             	mov    %ebx,(%esp)
80101744:	e8 b7 ea ff ff       	call   80100200 <brelse>
  cprintf("sb: size %d nblocks %d ninodes %d nlog %d logstart %d\
80101749:	ff 35 dc 15 11 80    	push   0x801115dc
8010174f:	ff 35 d8 15 11 80    	push   0x801115d8
80101755:	ff 35 d4 15 11 80    	push   0x801115d4
8010175b:	ff 35 d0 15 11 80    	push   0x801115d0
80101761:	ff 35 cc 15 11 80    	push   0x801115cc
80101767:	ff 35 c8 15 11 80    	push   0x801115c8
8010176d:	ff 35 c4 15 11 80    	push   0x801115c4
80101773:	68 58 7a 10 80       	push   $0x80107a58
80101778:	e8 53 ef ff ff       	call   801006d0 <cprintf>
}
8010177d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80101780:	83 c4 30             	add    $0x30,%esp
80101783:	c9                   	leave
80101784:	c3                   	ret
80101785:	8d 76 00             	lea    0x0(%esi),%esi
80101788:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010178f:	00 

80101790 <ialloc>:
{
80101790:	55                   	push   %ebp
80101791:	89 e5                	mov    %esp,%ebp
80101793:	57                   	push   %edi
80101794:	56                   	push   %esi
80101795:	53                   	push   %ebx
80101796:	83 ec 1c             	sub    $0x1c,%esp
80101799:	8b 45 0c             	mov    0xc(%ebp),%eax
8010179c:	8b 75 08             	mov    0x8(%ebp),%esi
8010179f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  for(inum = 1; inum < sb.ninodes; inum++){
801017a2:	83 3d cc 15 11 80 01 	cmpl   $0x1,0x801115cc
801017a9:	0f 86 ae 00 00 00    	jbe    8010185d <ialloc+0xcd>
801017af:	bb 01 00 00 00       	mov    $0x1,%ebx
801017b4:	eb 25                	jmp    801017db <ialloc+0x4b>
801017b6:	66 90                	xchg   %ax,%ax
801017b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801017bf:	00 
    brelse(bp);
801017c0:	83 ec 0c             	sub    $0xc,%esp
  for(inum = 1; inum < sb.ninodes; inum++){
801017c3:	83 c3 01             	add    $0x1,%ebx
    brelse(bp);
801017c6:	57                   	push   %edi
801017c7:	e8 34 ea ff ff       	call   80100200 <brelse>
  for(inum = 1; inum < sb.ninodes; inum++){
801017cc:	83 c4 10             	add    $0x10,%esp
801017cf:	3b 1d cc 15 11 80    	cmp    0x801115cc,%ebx
801017d5:	0f 83 82 00 00 00    	jae    8010185d <ialloc+0xcd>
    bp = bread(dev, IBLOCK(inum, sb));
801017db:	89 d8                	mov    %ebx,%eax
801017dd:	31 d2                	xor    %edx,%edx
801017df:	8b 0d d0 15 11 80    	mov    0x801115d0,%ecx
801017e5:	83 ec 08             	sub    $0x8,%esp
801017e8:	f7 35 e4 15 11 80    	divl   0x801115e4
801017ee:	03 0d d4 15 11 80    	add    0x801115d4,%ecx
801017f4:	0f af 05 e0 15 11 80 	imul   0x801115e0,%eax
801017fb:	01 c8                	add    %ecx,%eax
801017fd:	c1 ea 03             	shr    $0x3,%edx
80101800:	01 d0                	add    %edx,%eax
80101802:	50                   	push   %eax
80101803:	56                   	push   %esi
80101804:	e8 c7 e8 ff ff       	call   801000d0 <bread>
    if(dip->type == 0){  // a free inode
80101809:	83 c4 10             	add    $0x10,%esp
    bp = bread(dev, IBLOCK(inum, sb));
8010180c:	89 c7                	mov    %eax,%edi
    dip = (struct dinode*)bp->data + inum%IPB;
8010180e:	89 d8                	mov    %ebx,%eax
80101810:	83 e0 07             	and    $0x7,%eax
80101813:	c1 e0 06             	shl    $0x6,%eax
80101816:	8d 4c 07 5c          	lea    0x5c(%edi,%eax,1),%ecx
    if(dip->type == 0){  // a free inode
8010181a:	66 83 39 00          	cmpw   $0x0,(%ecx)
8010181e:	75 a0                	jne    801017c0 <ialloc+0x30>
      memset(dip, 0, sizeof(*dip));
80101820:	83 ec 04             	sub    $0x4,%esp
80101823:	6a 40                	push   $0x40
80101825:	6a 00                	push   $0x0
80101827:	51                   	push   %ecx
80101828:	89 4d e0             	mov    %ecx,-0x20(%ebp)
8010182b:	e8 d0 31 00 00       	call   80104a00 <memset>
      dip->type = type;
80101830:	0f b7 45 e4          	movzwl -0x1c(%ebp),%eax
80101834:	8b 4d e0             	mov    -0x20(%ebp),%ecx
80101837:	66 89 01             	mov    %ax,(%ecx)
      log_write(bp);   // mark it allocated on the disk
8010183a:	89 3c 24             	mov    %edi,(%esp)
8010183d:	e8 7e 19 00 00       	call   801031c0 <log_write>
      brelse(bp);
80101842:	89 3c 24             	mov    %edi,(%esp)
80101845:	e8 b6 e9 ff ff       	call   80100200 <brelse>
      return iget(dev, inum);
8010184a:	83 c4 10             	add    $0x10,%esp
}
8010184d:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return iget(dev, inum);
80101850:	89 da                	mov    %ebx,%edx
80101852:	89 f0                	mov    %esi,%eax
}
80101854:	5b                   	pop    %ebx
80101855:	5e                   	pop    %esi
80101856:	5f                   	pop    %edi
80101857:	5d                   	pop    %ebp
      return iget(dev, inum);
80101858:	e9 f3 f9 ff ff       	jmp    80101250 <iget>
  panic("ialloc: no inodes");
8010185d:	83 ec 0c             	sub    $0xc,%esp
80101860:	68 4b 76 10 80       	push   $0x8010764b
80101865:	e8 36 eb ff ff       	call   801003a0 <panic>
8010186a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80101870 <iupdate>:
{
80101870:	55                   	push   %ebp
80101871:	31 d2                	xor    %edx,%edx
80101873:	89 e5                	mov    %esp,%ebp
80101875:	56                   	push   %esi
80101876:	53                   	push   %ebx
80101877:	8b 5d 08             	mov    0x8(%ebp),%ebx
  bp = bread(ip->dev, IBLOCK(ip->inum, sb));
8010187a:	8b 0d d0 15 11 80    	mov    0x801115d0,%ecx
80101880:	03 0d d4 15 11 80    	add    0x801115d4,%ecx
80101886:	8b 43 04             	mov    0x4(%ebx),%eax
  memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
80101889:	83 c3 5c             	add    $0x5c,%ebx
  bp = bread(ip->dev, IBLOCK(ip->inum, sb));
8010188c:	83 ec 08             	sub    $0x8,%esp
8010188f:	f7 35 e4 15 11 80    	divl   0x801115e4
80101895:	0f af 05 e0 15 11 80 	imul   0x801115e0,%eax
8010189c:	01 c8                	add    %ecx,%eax
8010189e:	c1 ea 03             	shr    $0x3,%edx
801018a1:	01 d0                	add    %edx,%eax
801018a3:	50                   	push   %eax
801018a4:	ff 73 a4             	push   -0x5c(%ebx)
801018a7:	e8 24 e8 ff ff       	call   801000d0 <bread>
  dip->type = ip->type;
801018ac:	0f b7 53 f4          	movzwl -0xc(%ebx),%edx
  memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
801018b0:	83 c4 0c             	add    $0xc,%esp
  bp = bread(ip->dev, IBLOCK(ip->inum, sb));
801018b3:	89 c6                	mov    %eax,%esi
  dip = (struct dinode*)bp->data + ip->inum%IPB;
801018b5:	8b 43 a8             	mov    -0x58(%ebx),%eax
801018b8:	83 e0 07             	and    $0x7,%eax
801018bb:	c1 e0 06             	shl    $0x6,%eax
  dip->type = ip->type;
801018be:	66 89 54 06 5c       	mov    %dx,0x5c(%esi,%eax,1)
  dip->major = ip->major;
801018c3:	0f b7 53 f6          	movzwl -0xa(%ebx),%edx
801018c7:	66 89 54 06 5e       	mov    %dx,0x5e(%esi,%eax,1)
  dip->minor = ip->minor;
801018cc:	0f b7 53 f8          	movzwl -0x8(%ebx),%edx
801018d0:	66 89 54 06 60       	mov    %dx,0x60(%esi,%eax,1)
  dip->nlink = ip->nlink;
801018d5:	0f b7 53 fa          	movzwl -0x6(%ebx),%edx
801018d9:	66 89 54 06 62       	mov    %dx,0x62(%esi,%eax,1)
  dip->size = ip->size;
801018de:	8b 53 fc             	mov    -0x4(%ebx),%edx
801018e1:	89 54 06 64          	mov    %edx,0x64(%esi,%eax,1)
  memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
801018e5:	8d 44 06 68          	lea    0x68(%esi,%eax,1),%eax
801018e9:	6a 34                	push   $0x34
801018eb:	53                   	push   %ebx
801018ec:	50                   	push   %eax
801018ed:	e8 9e 31 00 00       	call   80104a90 <memmove>
  log_write(bp);
801018f2:	89 34 24             	mov    %esi,(%esp)
801018f5:	e8 c6 18 00 00       	call   801031c0 <log_write>
  brelse(bp);
801018fa:	83 c4 10             	add    $0x10,%esp
801018fd:	89 75 08             	mov    %esi,0x8(%ebp)
}
80101900:	8d 65 f8             	lea    -0x8(%ebp),%esp
80101903:	5b                   	pop    %ebx
80101904:	5e                   	pop    %esi
80101905:	5d                   	pop    %ebp
  brelse(bp);
80101906:	e9 f5 e8 ff ff       	jmp    80100200 <brelse>
8010190b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80101910 <idup>:
{
80101910:	55                   	push   %ebp
80101911:	89 e5                	mov    %esp,%ebp
80101913:	53                   	push   %ebx
80101914:	83 ec 10             	sub    $0x10,%esp
80101917:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquire(&icache.lock);
8010191a:	68 60 f9 10 80       	push   $0x8010f960
8010191f:	e8 bc 2f 00 00       	call   801048e0 <acquire>
  ip->ref++;
80101924:	83 43 08 01          	addl   $0x1,0x8(%ebx)
  release(&icache.lock);
80101928:	c7 04 24 60 f9 10 80 	movl   $0x8010f960,(%esp)
8010192f:	e8 4c 2f 00 00       	call   80104880 <release>
}
80101934:	89 d8                	mov    %ebx,%eax
80101936:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80101939:	c9                   	leave
8010193a:	c3                   	ret
8010193b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80101940 <ilock>:
{
80101940:	55                   	push   %ebp
80101941:	89 e5                	mov    %esp,%ebp
80101943:	53                   	push   %ebx
80101944:	83 ec 14             	sub    $0x14,%esp
80101947:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(ip == 0 || ip->ref < 1)
8010194a:	85 db                	test   %ebx,%ebx
8010194c:	0f 84 d4 00 00 00    	je     80101a26 <ilock+0xe6>
80101952:	8b 53 08             	mov    0x8(%ebx),%edx
80101955:	85 d2                	test   %edx,%edx
80101957:	0f 8e c9 00 00 00    	jle    80101a26 <ilock+0xe6>
  acquiresleep(&ip->lock);
8010195d:	83 ec 0c             	sub    $0xc,%esp
80101960:	8d 43 0c             	lea    0xc(%ebx),%eax
80101963:	50                   	push   %eax
80101964:	e8 57 2c 00 00       	call   801045c0 <acquiresleep>
  if(ip->valid == 0){
80101969:	8b 43 4c             	mov    0x4c(%ebx),%eax
8010196c:	83 c4 10             	add    $0x10,%esp
8010196f:	85 c0                	test   %eax,%eax
80101971:	74 0d                	je     80101980 <ilock+0x40>
}
80101973:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80101976:	c9                   	leave
80101977:	c3                   	ret
80101978:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010197f:	00 
    bp = bread(ip->dev, IBLOCK(ip->inum, sb));
80101980:	8b 43 04             	mov    0x4(%ebx),%eax
80101983:	31 d2                	xor    %edx,%edx
80101985:	8b 0d d0 15 11 80    	mov    0x801115d0,%ecx
8010198b:	83 ec 08             	sub    $0x8,%esp
8010198e:	03 0d d4 15 11 80    	add    0x801115d4,%ecx
80101994:	f7 35 e4 15 11 80    	divl   0x801115e4
8010199a:	0f af 05 e0 15 11 80 	imul   0x801115e0,%eax
801019a1:	01 c8                	add    %ecx,%eax
801019a3:	c1 ea 03             	shr    $0x3,%edx
801019a6:	01 d0                	add    %edx,%eax
801019a8:	50                   	push   %eax
801019a9:	ff 33                	push   (%ebx)
801019ab:	e8 20 e7 ff ff       	call   801000d0 <bread>
    memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
801019b0:	83 c4 0c             	add    $0xc,%esp
    bp = bread(ip->dev, IBLOCK(ip->inum, sb));
801019b3:	89 c2                	mov    %eax,%edx
    dip = (struct dinode*)bp->data + ip->inum%IPB;
801019b5:	8b 43 04             	mov    0x4(%ebx),%eax
801019b8:	89 55 f4             	mov    %edx,-0xc(%ebp)
801019bb:	83 e0 07             	and    $0x7,%eax
801019be:	c1 e0 06             	shl    $0x6,%eax
801019c1:	8d 44 02 5c          	lea    0x5c(%edx,%eax,1),%eax
    ip->type = dip->type;
801019c5:	0f b7 08             	movzwl (%eax),%ecx
    memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
801019c8:	83 c0 0c             	add    $0xc,%eax
    ip->type = dip->type;
801019cb:	66 89 4b 50          	mov    %cx,0x50(%ebx)
    ip->major = dip->major;
801019cf:	0f b7 48 f6          	movzwl -0xa(%eax),%ecx
801019d3:	66 89 4b 52          	mov    %cx,0x52(%ebx)
    ip->minor = dip->minor;
801019d7:	0f b7 48 f8          	movzwl -0x8(%eax),%ecx
801019db:	66 89 4b 54          	mov    %cx,0x54(%ebx)
    ip->nlink = dip->nlink;
801019df:	0f b7 48 fa          	movzwl -0x6(%eax),%ecx
801019e3:	66 89 4b 56          	mov    %cx,0x56(%ebx)
    ip->size = dip->size;
801019e7:	8b 48 fc             	mov    -0x4(%eax),%ecx
801019ea:	89 4b 58             	mov    %ecx,0x58(%ebx)
    memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
801019ed:	6a 34                	push   $0x34
801019ef:	50                   	push   %eax
801019f0:	8d 43 5c             	lea    0x5c(%ebx),%eax
801019f3:	50                   	push   %eax
801019f4:	e8 97 30 00 00       	call   80104a90 <memmove>
    brelse(bp);
801019f9:	8b 55 f4             	mov    -0xc(%ebp),%edx
801019fc:	89 14 24             	mov    %edx,(%esp)
801019ff:	e8 fc e7 ff ff       	call   80100200 <brelse>
    ip->valid = 1;
80101a04:	c7 43 4c 01 00 00 00 	movl   $0x1,0x4c(%ebx)
    if(ip->type == 0)
80101a0b:	83 c4 10             	add    $0x10,%esp
80101a0e:	66 83 7b 50 00       	cmpw   $0x0,0x50(%ebx)
80101a13:	0f 85 5a ff ff ff    	jne    80101973 <ilock+0x33>
      panic("ilock: no type");
80101a19:	83 ec 0c             	sub    $0xc,%esp
80101a1c:	68 63 76 10 80       	push   $0x80107663
80101a21:	e8 7a e9 ff ff       	call   801003a0 <panic>
    panic("ilock");
80101a26:	83 ec 0c             	sub    $0xc,%esp
80101a29:	68 5d 76 10 80       	push   $0x8010765d
80101a2e:	e8 6d e9 ff ff       	call   801003a0 <panic>
80101a33:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80101a38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101a3f:	00 

80101a40 <iunlock>:
{
80101a40:	55                   	push   %ebp
80101a41:	89 e5                	mov    %esp,%ebp
80101a43:	56                   	push   %esi
80101a44:	53                   	push   %ebx
80101a45:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(ip == 0 || !holdingsleep(&ip->lock) || ip->ref < 1)
80101a48:	85 db                	test   %ebx,%ebx
80101a4a:	74 28                	je     80101a74 <iunlock+0x34>
80101a4c:	83 ec 0c             	sub    $0xc,%esp
80101a4f:	8d 73 0c             	lea    0xc(%ebx),%esi
80101a52:	56                   	push   %esi
80101a53:	e8 08 2c 00 00       	call   80104660 <holdingsleep>
80101a58:	83 c4 10             	add    $0x10,%esp
80101a5b:	85 c0                	test   %eax,%eax
80101a5d:	74 15                	je     80101a74 <iunlock+0x34>
80101a5f:	8b 43 08             	mov    0x8(%ebx),%eax
80101a62:	85 c0                	test   %eax,%eax
80101a64:	7e 0e                	jle    80101a74 <iunlock+0x34>
  releasesleep(&ip->lock);
80101a66:	89 75 08             	mov    %esi,0x8(%ebp)
}
80101a69:	8d 65 f8             	lea    -0x8(%ebp),%esp
80101a6c:	5b                   	pop    %ebx
80101a6d:	5e                   	pop    %esi
80101a6e:	5d                   	pop    %ebp
  releasesleep(&ip->lock);
80101a6f:	e9 ac 2b 00 00       	jmp    80104620 <releasesleep>
    panic("iunlock");
80101a74:	83 ec 0c             	sub    $0xc,%esp
80101a77:	68 72 76 10 80       	push   $0x80107672
80101a7c:	e8 1f e9 ff ff       	call   801003a0 <panic>
80101a81:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80101a88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101a8f:	00 

80101a90 <iput>:
{
80101a90:	55                   	push   %ebp
80101a91:	89 e5                	mov    %esp,%ebp
80101a93:	57                   	push   %edi
80101a94:	56                   	push   %esi
80101a95:	53                   	push   %ebx
80101a96:	83 ec 28             	sub    $0x28,%esp
80101a99:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquiresleep(&ip->lock);
80101a9c:	8d 73 0c             	lea    0xc(%ebx),%esi
80101a9f:	56                   	push   %esi
80101aa0:	e8 1b 2b 00 00       	call   801045c0 <acquiresleep>
  if(ip->valid && ip->nlink == 0){
80101aa5:	8b 53 4c             	mov    0x4c(%ebx),%edx
80101aa8:	83 c4 10             	add    $0x10,%esp
80101aab:	85 d2                	test   %edx,%edx
80101aad:	74 07                	je     80101ab6 <iput+0x26>
80101aaf:	66 83 7b 56 00       	cmpw   $0x0,0x56(%ebx)
80101ab4:	74 32                	je     80101ae8 <iput+0x58>
  releasesleep(&ip->lock);
80101ab6:	83 ec 0c             	sub    $0xc,%esp
80101ab9:	56                   	push   %esi
80101aba:	e8 61 2b 00 00       	call   80104620 <releasesleep>
  acquire(&icache.lock);
80101abf:	c7 04 24 60 f9 10 80 	movl   $0x8010f960,(%esp)
80101ac6:	e8 15 2e 00 00       	call   801048e0 <acquire>
  ip->ref--;
80101acb:	83 6b 08 01          	subl   $0x1,0x8(%ebx)
  release(&icache.lock);
80101acf:	83 c4 10             	add    $0x10,%esp
80101ad2:	c7 45 08 60 f9 10 80 	movl   $0x8010f960,0x8(%ebp)
}
80101ad9:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101adc:	5b                   	pop    %ebx
80101add:	5e                   	pop    %esi
80101ade:	5f                   	pop    %edi
80101adf:	5d                   	pop    %ebp
  release(&icache.lock);
80101ae0:	e9 9b 2d 00 00       	jmp    80104880 <release>
80101ae5:	8d 76 00             	lea    0x0(%esi),%esi
    acquire(&icache.lock);
80101ae8:	83 ec 0c             	sub    $0xc,%esp
80101aeb:	68 60 f9 10 80       	push   $0x8010f960
80101af0:	e8 eb 2d 00 00       	call   801048e0 <acquire>
    int r = ip->ref;
80101af5:	8b 7b 08             	mov    0x8(%ebx),%edi
    release(&icache.lock);
80101af8:	c7 04 24 60 f9 10 80 	movl   $0x8010f960,(%esp)
80101aff:	e8 7c 2d 00 00       	call   80104880 <release>
    if(r == 1){
80101b04:	83 c4 10             	add    $0x10,%esp
80101b07:	83 ff 01             	cmp    $0x1,%edi
80101b0a:	75 aa                	jne    80101ab6 <iput+0x26>
80101b0c:	89 f7                	mov    %esi,%edi
80101b0e:	89 d9                	mov    %ebx,%ecx
80101b10:	8d b3 8c 00 00 00    	lea    0x8c(%ebx),%esi
80101b16:	83 c3 5c             	add    $0x5c,%ebx
80101b19:	eb 0c                	jmp    80101b27 <iput+0x97>
80101b1b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
{
  int i, j;
  struct buf *bp;
  uint *a;

  for(i = 0; i < NDIRECT; i++){
80101b20:	83 c3 04             	add    $0x4,%ebx
80101b23:	39 f3                	cmp    %esi,%ebx
80101b25:	74 21                	je     80101b48 <iput+0xb8>
    if(ip->addrs[i]){
80101b27:	8b 13                	mov    (%ebx),%edx
80101b29:	85 d2                	test   %edx,%edx
80101b2b:	74 f3                	je     80101b20 <iput+0x90>
      bfree(ip->dev, ip->addrs[i]);
80101b2d:	8b 01                	mov    (%ecx),%eax
80101b2f:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
80101b32:	e8 59 f8 ff ff       	call   80101390 <bfree>
      ip->addrs[i] = 0;
80101b37:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
80101b3d:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
80101b40:	eb de                	jmp    80101b20 <iput+0x90>
80101b42:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    }
  }

  if(ip->addrs[NDIRECT]){
80101b48:	8b 81 8c 00 00 00    	mov    0x8c(%ecx),%eax
80101b4e:	89 fe                	mov    %edi,%esi
80101b50:	89 cb                	mov    %ecx,%ebx
80101b52:	85 c0                	test   %eax,%eax
80101b54:	75 2d                	jne    80101b83 <iput+0xf3>
    bfree(ip->dev, ip->addrs[NDIRECT]);
    ip->addrs[NDIRECT] = 0;
  }

  ip->size = 0;
  iupdate(ip);
80101b56:	83 ec 0c             	sub    $0xc,%esp
  ip->size = 0;
80101b59:	c7 43 58 00 00 00 00 	movl   $0x0,0x58(%ebx)
  iupdate(ip);
80101b60:	53                   	push   %ebx
80101b61:	e8 0a fd ff ff       	call   80101870 <iupdate>
      ip->type = 0;
80101b66:	31 c0                	xor    %eax,%eax
80101b68:	66 89 43 50          	mov    %ax,0x50(%ebx)
      iupdate(ip);
80101b6c:	89 1c 24             	mov    %ebx,(%esp)
80101b6f:	e8 fc fc ff ff       	call   80101870 <iupdate>
      ip->valid = 0;
80101b74:	c7 43 4c 00 00 00 00 	movl   $0x0,0x4c(%ebx)
80101b7b:	83 c4 10             	add    $0x10,%esp
80101b7e:	e9 33 ff ff ff       	jmp    80101ab6 <iput+0x26>
    bp = bread(ip->dev, ip->addrs[NDIRECT]);
80101b83:	83 ec 08             	sub    $0x8,%esp
80101b86:	50                   	push   %eax
80101b87:	ff 31                	push   (%ecx)
80101b89:	e8 42 e5 ff ff       	call   801000d0 <bread>
    for(j = 0; j < NINDIRECT; j++){
80101b8e:	83 c4 10             	add    $0x10,%esp
80101b91:	89 d9                	mov    %ebx,%ecx
80101b93:	89 7d e0             	mov    %edi,-0x20(%ebp)
80101b96:	89 45 dc             	mov    %eax,-0x24(%ebp)
80101b99:	8d 70 5c             	lea    0x5c(%eax),%esi
80101b9c:	8d 98 5c 02 00 00    	lea    0x25c(%eax),%ebx
80101ba2:	eb 13                	jmp    80101bb7 <iput+0x127>
80101ba4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80101ba8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101baf:	00 
80101bb0:	83 c6 04             	add    $0x4,%esi
80101bb3:	39 de                	cmp    %ebx,%esi
80101bb5:	74 15                	je     80101bcc <iput+0x13c>
      if(a[j])
80101bb7:	8b 16                	mov    (%esi),%edx
80101bb9:	85 d2                	test   %edx,%edx
80101bbb:	74 f3                	je     80101bb0 <iput+0x120>
        bfree(ip->dev, a[j]);
80101bbd:	8b 01                	mov    (%ecx),%eax
80101bbf:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
80101bc2:	e8 c9 f7 ff ff       	call   80101390 <bfree>
80101bc7:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
80101bca:	eb e4                	jmp    80101bb0 <iput+0x120>
    brelse(bp);
80101bcc:	8b 45 dc             	mov    -0x24(%ebp),%eax
80101bcf:	83 ec 0c             	sub    $0xc,%esp
80101bd2:	8b 75 e0             	mov    -0x20(%ebp),%esi
80101bd5:	89 cb                	mov    %ecx,%ebx
80101bd7:	50                   	push   %eax
80101bd8:	e8 23 e6 ff ff       	call   80100200 <brelse>
    bfree(ip->dev, ip->addrs[NDIRECT]);
80101bdd:	8b 93 8c 00 00 00    	mov    0x8c(%ebx),%edx
80101be3:	8b 03                	mov    (%ebx),%eax
80101be5:	e8 a6 f7 ff ff       	call   80101390 <bfree>
    ip->addrs[NDIRECT] = 0;
80101bea:	83 c4 10             	add    $0x10,%esp
80101bed:	c7 83 8c 00 00 00 00 	movl   $0x0,0x8c(%ebx)
80101bf4:	00 00 00 
80101bf7:	e9 5a ff ff ff       	jmp    80101b56 <iput+0xc6>
80101bfc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80101c00 <iunlockput>:
{
80101c00:	55                   	push   %ebp
80101c01:	89 e5                	mov    %esp,%ebp
80101c03:	56                   	push   %esi
80101c04:	53                   	push   %ebx
80101c05:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(ip == 0 || !holdingsleep(&ip->lock) || ip->ref < 1)
80101c08:	85 db                	test   %ebx,%ebx
80101c0a:	74 34                	je     80101c40 <iunlockput+0x40>
80101c0c:	83 ec 0c             	sub    $0xc,%esp
80101c0f:	8d 73 0c             	lea    0xc(%ebx),%esi
80101c12:	56                   	push   %esi
80101c13:	e8 48 2a 00 00       	call   80104660 <holdingsleep>
80101c18:	83 c4 10             	add    $0x10,%esp
80101c1b:	85 c0                	test   %eax,%eax
80101c1d:	74 21                	je     80101c40 <iunlockput+0x40>
80101c1f:	8b 43 08             	mov    0x8(%ebx),%eax
80101c22:	85 c0                	test   %eax,%eax
80101c24:	7e 1a                	jle    80101c40 <iunlockput+0x40>
  releasesleep(&ip->lock);
80101c26:	83 ec 0c             	sub    $0xc,%esp
80101c29:	56                   	push   %esi
80101c2a:	e8 f1 29 00 00       	call   80104620 <releasesleep>
  iput(ip);
80101c2f:	83 c4 10             	add    $0x10,%esp
80101c32:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
80101c35:	8d 65 f8             	lea    -0x8(%ebp),%esp
80101c38:	5b                   	pop    %ebx
80101c39:	5e                   	pop    %esi
80101c3a:	5d                   	pop    %ebp
  iput(ip);
80101c3b:	e9 50 fe ff ff       	jmp    80101a90 <iput>
    panic("iunlock");
80101c40:	83 ec 0c             	sub    $0xc,%esp
80101c43:	68 72 76 10 80       	push   $0x80107672
80101c48:	e8 53 e7 ff ff       	call   801003a0 <panic>
80101c4d:	8d 76 00             	lea    0x0(%esi),%esi

80101c50 <stati>:

// Copy stat information from inode.
// Caller must hold ip->lock.
void
stati(struct inode *ip, struct stat *st)
{
80101c50:	55                   	push   %ebp
80101c51:	89 e5                	mov    %esp,%ebp
80101c53:	8b 55 08             	mov    0x8(%ebp),%edx
80101c56:	8b 45 0c             	mov    0xc(%ebp),%eax
  st->dev = ip->dev;
80101c59:	8b 0a                	mov    (%edx),%ecx
80101c5b:	89 48 04             	mov    %ecx,0x4(%eax)
  st->ino = ip->inum;
80101c5e:	8b 4a 04             	mov    0x4(%edx),%ecx
80101c61:	89 48 08             	mov    %ecx,0x8(%eax)
  st->type = ip->type;
80101c64:	0f b7 4a 50          	movzwl 0x50(%edx),%ecx
80101c68:	66 89 08             	mov    %cx,(%eax)
  st->nlink = ip->nlink;
80101c6b:	0f b7 4a 56          	movzwl 0x56(%edx),%ecx
80101c6f:	66 89 48 0c          	mov    %cx,0xc(%eax)
  st->size = ip->size;
80101c73:	8b 52 58             	mov    0x58(%edx),%edx
80101c76:	89 50 10             	mov    %edx,0x10(%eax)
}
80101c79:	5d                   	pop    %ebp
80101c7a:	c3                   	ret
80101c7b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80101c80 <readi>:
//PAGEBREAK!
// Read data from inode.
// Caller must hold ip->lock.
int
readi(struct inode *ip, char *dst, uint off, uint n)
{
80101c80:	55                   	push   %ebp
80101c81:	89 e5                	mov    %esp,%ebp
80101c83:	57                   	push   %edi
80101c84:	56                   	push   %esi
80101c85:	53                   	push   %ebx
80101c86:	83 ec 1c             	sub    $0x1c,%esp
80101c89:	8b 45 0c             	mov    0xc(%ebp),%eax
80101c8c:	8b 75 08             	mov    0x8(%ebp),%esi
80101c8f:	8b 7d 10             	mov    0x10(%ebp),%edi
80101c92:	89 45 e0             	mov    %eax,-0x20(%ebp)
80101c95:	8b 45 14             	mov    0x14(%ebp),%eax
80101c98:	89 75 d8             	mov    %esi,-0x28(%ebp)
  uint tot, m;
  struct buf *bp;

  if(ip->type == T_DEV){
80101c9b:	66 83 7e 50 03       	cmpw   $0x3,0x50(%esi)
80101ca0:	0f 84 aa 00 00 00    	je     80101d50 <readi+0xd0>
    if(ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].read)
      return -1;
    return devsw[ip->major].read(ip, dst, n);
  }

  if(off > ip->size || off + n < off)
80101ca6:	8b 75 d8             	mov    -0x28(%ebp),%esi
80101ca9:	8b 56 58             	mov    0x58(%esi),%edx
80101cac:	39 fa                	cmp    %edi,%edx
80101cae:	0f 82 bd 00 00 00    	jb     80101d71 <readi+0xf1>
80101cb4:	89 f9                	mov    %edi,%ecx
80101cb6:	31 db                	xor    %ebx,%ebx
80101cb8:	01 c1                	add    %eax,%ecx
80101cba:	0f 92 c3             	setb   %bl
80101cbd:	89 5d e4             	mov    %ebx,-0x1c(%ebp)
80101cc0:	0f 82 ab 00 00 00    	jb     80101d71 <readi+0xf1>
    return -1;
  if(off + n > ip->size)
    n = ip->size - off;
80101cc6:	89 d3                	mov    %edx,%ebx
80101cc8:	29 fb                	sub    %edi,%ebx
80101cca:	39 ca                	cmp    %ecx,%edx
80101ccc:	0f 42 c3             	cmovb  %ebx,%eax

  for(tot=0; tot<n; tot+=m, off+=m, dst+=m){
80101ccf:	85 c0                	test   %eax,%eax
80101cd1:	74 73                	je     80101d46 <readi+0xc6>
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
    m = min(n - tot, BSIZE - off%BSIZE);
80101cd3:	8b 75 e4             	mov    -0x1c(%ebp),%esi
80101cd6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80101cd9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
80101ce0:	8b 5d d8             	mov    -0x28(%ebp),%ebx
80101ce3:	89 fa                	mov    %edi,%edx
80101ce5:	c1 ea 09             	shr    $0x9,%edx
80101ce8:	89 d8                	mov    %ebx,%eax
80101cea:	e8 b1 f8 ff ff       	call   801015a0 <bmap>
80101cef:	83 ec 08             	sub    $0x8,%esp
80101cf2:	50                   	push   %eax
80101cf3:	ff 33                	push   (%ebx)
80101cf5:	e8 d6 e3 ff ff       	call   801000d0 <bread>
    m = min(n - tot, BSIZE - off%BSIZE);
80101cfa:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
80101cfd:	b9 00 02 00 00       	mov    $0x200,%ecx
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
80101d02:	89 c2                	mov    %eax,%edx
    m = min(n - tot, BSIZE - off%BSIZE);
80101d04:	89 f8                	mov    %edi,%eax
80101d06:	25 ff 01 00 00       	and    $0x1ff,%eax
80101d0b:	29 f3                	sub    %esi,%ebx
80101d0d:	29 c1                	sub    %eax,%ecx
    memmove(dst, bp->data + off%BSIZE, m);
80101d0f:	8d 44 02 5c          	lea    0x5c(%edx,%eax,1),%eax
    m = min(n - tot, BSIZE - off%BSIZE);
80101d13:	39 d9                	cmp    %ebx,%ecx
80101d15:	0f 46 d9             	cmovbe %ecx,%ebx
    memmove(dst, bp->data + off%BSIZE, m);
80101d18:	83 c4 0c             	add    $0xc,%esp
80101d1b:	53                   	push   %ebx
  for(tot=0; tot<n; tot+=m, off+=m, dst+=m){
80101d1c:	01 de                	add    %ebx,%esi
80101d1e:	01 df                	add    %ebx,%edi
    memmove(dst, bp->data + off%BSIZE, m);
80101d20:	89 55 dc             	mov    %edx,-0x24(%ebp)
80101d23:	50                   	push   %eax
80101d24:	ff 75 e0             	push   -0x20(%ebp)
80101d27:	e8 64 2d 00 00       	call   80104a90 <memmove>
    brelse(bp);
80101d2c:	8b 55 dc             	mov    -0x24(%ebp),%edx
80101d2f:	89 14 24             	mov    %edx,(%esp)
80101d32:	e8 c9 e4 ff ff       	call   80100200 <brelse>
  for(tot=0; tot<n; tot+=m, off+=m, dst+=m){
80101d37:	01 5d e0             	add    %ebx,-0x20(%ebp)
80101d3a:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
80101d3d:	83 c4 10             	add    $0x10,%esp
80101d40:	39 de                	cmp    %ebx,%esi
80101d42:	72 9c                	jb     80101ce0 <readi+0x60>
80101d44:	89 d8                	mov    %ebx,%eax
  }
  return n;
}
80101d46:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101d49:	5b                   	pop    %ebx
80101d4a:	5e                   	pop    %esi
80101d4b:	5f                   	pop    %edi
80101d4c:	5d                   	pop    %ebp
80101d4d:	c3                   	ret
80101d4e:	66 90                	xchg   %ax,%ax
    if(ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].read)
80101d50:	0f bf 56 52          	movswl 0x52(%esi),%edx
80101d54:	66 83 fa 09          	cmp    $0x9,%dx
80101d58:	77 17                	ja     80101d71 <readi+0xf1>
80101d5a:	8b 14 d5 00 f9 10 80 	mov    -0x7fef0700(,%edx,8),%edx
80101d61:	85 d2                	test   %edx,%edx
80101d63:	74 0c                	je     80101d71 <readi+0xf1>
    return devsw[ip->major].read(ip, dst, n);
80101d65:	89 45 10             	mov    %eax,0x10(%ebp)
}
80101d68:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101d6b:	5b                   	pop    %ebx
80101d6c:	5e                   	pop    %esi
80101d6d:	5f                   	pop    %edi
80101d6e:	5d                   	pop    %ebp
    return devsw[ip->major].read(ip, dst, n);
80101d6f:	ff e2                	jmp    *%edx
      return -1;
80101d71:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80101d76:	eb ce                	jmp    80101d46 <readi+0xc6>
80101d78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101d7f:	00 

80101d80 <writei>:
// PAGEBREAK!
// Write data to inode.
// Caller must hold ip->lock.
int
writei(struct inode *ip, char *src, uint off, uint n)
{
80101d80:	55                   	push   %ebp
80101d81:	89 e5                	mov    %esp,%ebp
80101d83:	57                   	push   %edi
80101d84:	56                   	push   %esi
80101d85:	53                   	push   %ebx
80101d86:	83 ec 1c             	sub    $0x1c,%esp
80101d89:	8b 7d 0c             	mov    0xc(%ebp),%edi
80101d8c:	8b 55 14             	mov    0x14(%ebp),%edx
80101d8f:	8b 45 08             	mov    0x8(%ebp),%eax
80101d92:	89 7d dc             	mov    %edi,-0x24(%ebp)
80101d95:	8b 7d 10             	mov    0x10(%ebp),%edi
80101d98:	89 55 e0             	mov    %edx,-0x20(%ebp)
  uint tot, m;
  struct buf *bp;

  if(ip->type == T_DEV){
80101d9b:	66 83 78 50 03       	cmpw   $0x3,0x50(%eax)
80101da0:	0f 84 ba 00 00 00    	je     80101e60 <writei+0xe0>
    if(ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].write)
      return -1;
    return devsw[ip->major].write(ip, src, n);
  }

  if(off > ip->size || off + n < off)
80101da6:	39 78 58             	cmp    %edi,0x58(%eax)
80101da9:	0f 82 ea 00 00 00    	jb     80101e99 <writei+0x119>
    return -1;
  if(off + n > MAXFILE*BSIZE)
80101daf:	8b 4d e0             	mov    -0x20(%ebp),%ecx
80101db2:	89 ca                	mov    %ecx,%edx
80101db4:	01 fa                	add    %edi,%edx
80101db6:	0f 82 dd 00 00 00    	jb     80101e99 <writei+0x119>
80101dbc:	81 fa 00 18 01 00    	cmp    $0x11800,%edx
80101dc2:	0f 87 d1 00 00 00    	ja     80101e99 <writei+0x119>
    log_write(bp);
    brelse(bp);
  }*/

  // IN writei (fs.c) - The FIX
for(tot=0; tot<n; tot+=m, off+=m, src+=m){
80101dc8:	85 c9                	test   %ecx,%ecx
80101dca:	0f 84 85 00 00 00    	je     80101e55 <writei+0xd5>
80101dd0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  uint addr = bmap(ip, off/BSIZE); // 1. Get address first
  if(addr == 0)                    // 2. Check if disk is full
    break;                         // 3. Stop writing gracefully

  bp = bread(ip->dev, addr);       // 4. Only read if address is valid
  m = min(n - tot, BSIZE - off%BSIZE);
80101dd7:	89 45 d8             	mov    %eax,-0x28(%ebp)
80101dda:	eb 5e                	jmp    80101e3a <writei+0xba>
80101ddc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  bp = bread(ip->dev, addr);       // 4. Only read if address is valid
80101de0:	83 ec 08             	sub    $0x8,%esp
80101de3:	50                   	push   %eax
80101de4:	ff 36                	push   (%esi)
80101de6:	e8 e5 e2 ff ff       	call   801000d0 <bread>
  m = min(n - tot, BSIZE - off%BSIZE);
80101deb:	b9 00 02 00 00       	mov    $0x200,%ecx
80101df0:	8b 5d e0             	mov    -0x20(%ebp),%ebx
80101df3:	2b 5d e4             	sub    -0x1c(%ebp),%ebx
  bp = bread(ip->dev, addr);       // 4. Only read if address is valid
80101df6:	89 c6                	mov    %eax,%esi
  m = min(n - tot, BSIZE - off%BSIZE);
80101df8:	89 f8                	mov    %edi,%eax
80101dfa:	25 ff 01 00 00       	and    $0x1ff,%eax
80101dff:	29 c1                	sub    %eax,%ecx
  memmove(bp->data + off%BSIZE, src, m);
80101e01:	8d 44 06 5c          	lea    0x5c(%esi,%eax,1),%eax
  m = min(n - tot, BSIZE - off%BSIZE);
80101e05:	39 d9                	cmp    %ebx,%ecx
80101e07:	0f 46 d9             	cmovbe %ecx,%ebx
  memmove(bp->data + off%BSIZE, src, m);
80101e0a:	83 c4 0c             	add    $0xc,%esp
80101e0d:	53                   	push   %ebx
for(tot=0; tot<n; tot+=m, off+=m, src+=m){
80101e0e:	01 df                	add    %ebx,%edi
  memmove(bp->data + off%BSIZE, src, m);
80101e10:	ff 75 dc             	push   -0x24(%ebp)
80101e13:	50                   	push   %eax
80101e14:	e8 77 2c 00 00       	call   80104a90 <memmove>
  log_write(bp);
80101e19:	89 34 24             	mov    %esi,(%esp)
80101e1c:	e8 9f 13 00 00       	call   801031c0 <log_write>
  brelse(bp);
80101e21:	89 34 24             	mov    %esi,(%esp)
80101e24:	e8 d7 e3 ff ff       	call   80100200 <brelse>
for(tot=0; tot<n; tot+=m, off+=m, src+=m){
80101e29:	01 5d e4             	add    %ebx,-0x1c(%ebp)
80101e2c:	83 c4 10             	add    $0x10,%esp
80101e2f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
80101e32:	01 5d dc             	add    %ebx,-0x24(%ebp)
80101e35:	3b 45 e0             	cmp    -0x20(%ebp),%eax
80101e38:	73 13                	jae    80101e4d <writei+0xcd>
  uint addr = bmap(ip, off/BSIZE); // 1. Get address first
80101e3a:	8b 75 d8             	mov    -0x28(%ebp),%esi
80101e3d:	89 fa                	mov    %edi,%edx
80101e3f:	c1 ea 09             	shr    $0x9,%edx
80101e42:	89 f0                	mov    %esi,%eax
80101e44:	e8 57 f7 ff ff       	call   801015a0 <bmap>
  if(addr == 0)                    // 2. Check if disk is full
80101e49:	85 c0                	test   %eax,%eax
80101e4b:	75 93                	jne    80101de0 <writei+0x60>
} 
//** fix */
  if(n > 0 && off > ip->size){
80101e4d:	8b 45 d8             	mov    -0x28(%ebp),%eax
80101e50:	39 78 58             	cmp    %edi,0x58(%eax)
80101e53:	72 33                	jb     80101e88 <writei+0x108>
    ip->size = off;
    iupdate(ip);
  }
  return n;
80101e55:	8b 45 e0             	mov    -0x20(%ebp),%eax
}
80101e58:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101e5b:	5b                   	pop    %ebx
80101e5c:	5e                   	pop    %esi
80101e5d:	5f                   	pop    %edi
80101e5e:	5d                   	pop    %ebp
80101e5f:	c3                   	ret
    if(ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].write)
80101e60:	0f bf 40 52          	movswl 0x52(%eax),%eax
80101e64:	66 83 f8 09          	cmp    $0x9,%ax
80101e68:	77 2f                	ja     80101e99 <writei+0x119>
80101e6a:	8b 04 c5 04 f9 10 80 	mov    -0x7fef06fc(,%eax,8),%eax
80101e71:	85 c0                	test   %eax,%eax
80101e73:	74 24                	je     80101e99 <writei+0x119>
    return devsw[ip->major].write(ip, src, n);
80101e75:	89 55 10             	mov    %edx,0x10(%ebp)
}
80101e78:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101e7b:	5b                   	pop    %ebx
80101e7c:	5e                   	pop    %esi
80101e7d:	5f                   	pop    %edi
80101e7e:	5d                   	pop    %ebp
    return devsw[ip->major].write(ip, src, n);
80101e7f:	ff e0                	jmp    *%eax
80101e81:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    iupdate(ip);
80101e88:	83 ec 0c             	sub    $0xc,%esp
    ip->size = off;
80101e8b:	89 78 58             	mov    %edi,0x58(%eax)
    iupdate(ip);
80101e8e:	50                   	push   %eax
80101e8f:	e8 dc f9 ff ff       	call   80101870 <iupdate>
80101e94:	83 c4 10             	add    $0x10,%esp
80101e97:	eb bc                	jmp    80101e55 <writei+0xd5>
      return -1;
80101e99:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80101e9e:	eb b8                	jmp    80101e58 <writei+0xd8>

80101ea0 <namecmp>:
//PAGEBREAK!
// Directories

int
namecmp(const char *s, const char *t)
{
80101ea0:	55                   	push   %ebp
80101ea1:	89 e5                	mov    %esp,%ebp
80101ea3:	83 ec 0c             	sub    $0xc,%esp
  return strncmp(s, t, DIRSIZ);
80101ea6:	6a 0e                	push   $0xe
80101ea8:	ff 75 0c             	push   0xc(%ebp)
80101eab:	ff 75 08             	push   0x8(%ebp)
80101eae:	e8 4d 2c 00 00       	call   80104b00 <strncmp>
}
80101eb3:	c9                   	leave
80101eb4:	c3                   	ret
80101eb5:	8d 76 00             	lea    0x0(%esi),%esi
80101eb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101ebf:	00 

80101ec0 <dirlookup>:

// Look for a directory entry in a directory.
// If found, set *poff to byte offset of entry.
struct inode*
dirlookup(struct inode *dp, char *name, uint *poff)
{
80101ec0:	55                   	push   %ebp
80101ec1:	89 e5                	mov    %esp,%ebp
80101ec3:	57                   	push   %edi
80101ec4:	56                   	push   %esi
80101ec5:	53                   	push   %ebx
80101ec6:	83 ec 1c             	sub    $0x1c,%esp
80101ec9:	8b 5d 08             	mov    0x8(%ebp),%ebx
  uint off, inum;
  struct dirent de;

  if(dp->type != T_DIR)
80101ecc:	66 83 7b 50 01       	cmpw   $0x1,0x50(%ebx)
80101ed1:	0f 85 8d 00 00 00    	jne    80101f64 <dirlookup+0xa4>
    panic("dirlookup not DIR");

  for(off = 0; off < dp->size; off += sizeof(de)){
80101ed7:	8b 53 58             	mov    0x58(%ebx),%edx
80101eda:	31 ff                	xor    %edi,%edi
80101edc:	8d 75 d8             	lea    -0x28(%ebp),%esi
80101edf:	85 d2                	test   %edx,%edx
80101ee1:	74 46                	je     80101f29 <dirlookup+0x69>
80101ee3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80101ee8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101eef:	00 
    if(readi(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
80101ef0:	6a 10                	push   $0x10
80101ef2:	57                   	push   %edi
80101ef3:	56                   	push   %esi
80101ef4:	53                   	push   %ebx
80101ef5:	e8 86 fd ff ff       	call   80101c80 <readi>
80101efa:	83 c4 10             	add    $0x10,%esp
80101efd:	83 f8 10             	cmp    $0x10,%eax
80101f00:	75 55                	jne    80101f57 <dirlookup+0x97>
      panic("dirlookup read");
    if(de.inum == 0)
80101f02:	66 83 7d d8 00       	cmpw   $0x0,-0x28(%ebp)
80101f07:	74 18                	je     80101f21 <dirlookup+0x61>
  return strncmp(s, t, DIRSIZ);
80101f09:	83 ec 04             	sub    $0x4,%esp
80101f0c:	8d 45 da             	lea    -0x26(%ebp),%eax
80101f0f:	6a 0e                	push   $0xe
80101f11:	50                   	push   %eax
80101f12:	ff 75 0c             	push   0xc(%ebp)
80101f15:	e8 e6 2b 00 00       	call   80104b00 <strncmp>
      continue;
    if(namecmp(name, de.name) == 0){
80101f1a:	83 c4 10             	add    $0x10,%esp
80101f1d:	85 c0                	test   %eax,%eax
80101f1f:	74 17                	je     80101f38 <dirlookup+0x78>
  for(off = 0; off < dp->size; off += sizeof(de)){
80101f21:	83 c7 10             	add    $0x10,%edi
80101f24:	3b 7b 58             	cmp    0x58(%ebx),%edi
80101f27:	72 c7                	jb     80101ef0 <dirlookup+0x30>
      return iget(dp->dev, inum);
    }
  }

  return 0;
}
80101f29:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
80101f2c:	31 c0                	xor    %eax,%eax
}
80101f2e:	5b                   	pop    %ebx
80101f2f:	5e                   	pop    %esi
80101f30:	5f                   	pop    %edi
80101f31:	5d                   	pop    %ebp
80101f32:	c3                   	ret
80101f33:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      if(poff)
80101f38:	8b 45 10             	mov    0x10(%ebp),%eax
80101f3b:	85 c0                	test   %eax,%eax
80101f3d:	74 05                	je     80101f44 <dirlookup+0x84>
        *poff = off;
80101f3f:	8b 45 10             	mov    0x10(%ebp),%eax
80101f42:	89 38                	mov    %edi,(%eax)
      inum = de.inum;
80101f44:	0f b7 55 d8          	movzwl -0x28(%ebp),%edx
      return iget(dp->dev, inum);
80101f48:	8b 03                	mov    (%ebx),%eax
80101f4a:	e8 01 f3 ff ff       	call   80101250 <iget>
}
80101f4f:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101f52:	5b                   	pop    %ebx
80101f53:	5e                   	pop    %esi
80101f54:	5f                   	pop    %edi
80101f55:	5d                   	pop    %ebp
80101f56:	c3                   	ret
      panic("dirlookup read");
80101f57:	83 ec 0c             	sub    $0xc,%esp
80101f5a:	68 8c 76 10 80       	push   $0x8010768c
80101f5f:	e8 3c e4 ff ff       	call   801003a0 <panic>
    panic("dirlookup not DIR");
80101f64:	83 ec 0c             	sub    $0xc,%esp
80101f67:	68 7a 76 10 80       	push   $0x8010767a
80101f6c:	e8 2f e4 ff ff       	call   801003a0 <panic>
80101f71:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80101f78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101f7f:	00 

80101f80 <namex>:
// If parent != 0, return the inode for the parent and copy the final
// path element into name, which must have room for DIRSIZ bytes.
// Must be called inside a transaction since it calls iput().
static struct inode*
namex(char *path, int nameiparent, char *name)
{
80101f80:	55                   	push   %ebp
80101f81:	89 e5                	mov    %esp,%ebp
80101f83:	57                   	push   %edi
80101f84:	56                   	push   %esi
80101f85:	53                   	push   %ebx
80101f86:	89 c3                	mov    %eax,%ebx
80101f88:	83 ec 1c             	sub    $0x1c,%esp
80101f8b:	89 55 dc             	mov    %edx,-0x24(%ebp)
80101f8e:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  struct inode *ip, *next;

  if(*path == '/')
80101f91:	80 38 2f             	cmpb   $0x2f,(%eax)
80101f94:	0f 84 bc 01 00 00    	je     80102156 <namex+0x1d6>
    ip = iget(ROOTDEV, ROOTINO);
  else
    ip = idup(myproc()->cwd);
80101f9a:	e8 81 1c 00 00       	call   80103c20 <myproc>
  acquire(&icache.lock);
80101f9f:	83 ec 0c             	sub    $0xc,%esp
    ip = idup(myproc()->cwd);
80101fa2:	8b 70 68             	mov    0x68(%eax),%esi
  acquire(&icache.lock);
80101fa5:	68 60 f9 10 80       	push   $0x8010f960
80101faa:	e8 31 29 00 00       	call   801048e0 <acquire>
  ip->ref++;
80101faf:	83 46 08 01          	addl   $0x1,0x8(%esi)
  release(&icache.lock);
80101fb3:	c7 04 24 60 f9 10 80 	movl   $0x8010f960,(%esp)
80101fba:	e8 c1 28 00 00       	call   80104880 <release>
80101fbf:	83 c4 10             	add    $0x10,%esp
80101fc2:	eb 0f                	jmp    80101fd3 <namex+0x53>
80101fc4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80101fc8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101fcf:	00 
    path++;
80101fd0:	83 c3 01             	add    $0x1,%ebx
  while(*path == '/')
80101fd3:	0f b6 03             	movzbl (%ebx),%eax
80101fd6:	3c 2f                	cmp    $0x2f,%al
80101fd8:	74 f6                	je     80101fd0 <namex+0x50>
  if(*path == 0)
80101fda:	84 c0                	test   %al,%al
80101fdc:	0f 84 16 01 00 00    	je     801020f8 <namex+0x178>
  while(*path != '/' && *path != 0)
80101fe2:	0f b6 03             	movzbl (%ebx),%eax
80101fe5:	84 c0                	test   %al,%al
80101fe7:	0f 84 23 01 00 00    	je     80102110 <namex+0x190>
80101fed:	89 df                	mov    %ebx,%edi
80101fef:	3c 2f                	cmp    $0x2f,%al
80101ff1:	0f 84 19 01 00 00    	je     80102110 <namex+0x190>
80101ff7:	90                   	nop
80101ff8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101fff:	00 
80102000:	0f b6 47 01          	movzbl 0x1(%edi),%eax
    path++;
80102004:	83 c7 01             	add    $0x1,%edi
  while(*path != '/' && *path != 0)
80102007:	3c 2f                	cmp    $0x2f,%al
80102009:	74 04                	je     8010200f <namex+0x8f>
8010200b:	84 c0                	test   %al,%al
8010200d:	75 f1                	jne    80102000 <namex+0x80>
  len = path - s;
8010200f:	89 f8                	mov    %edi,%eax
80102011:	29 d8                	sub    %ebx,%eax
  if(len >= DIRSIZ)
80102013:	83 f8 0d             	cmp    $0xd,%eax
80102016:	0f 8e b4 00 00 00    	jle    801020d0 <namex+0x150>
    memmove(name, s, DIRSIZ);
8010201c:	83 ec 04             	sub    $0x4,%esp
8010201f:	6a 0e                	push   $0xe
80102021:	53                   	push   %ebx
80102022:	89 fb                	mov    %edi,%ebx
80102024:	ff 75 e4             	push   -0x1c(%ebp)
80102027:	e8 64 2a 00 00       	call   80104a90 <memmove>
8010202c:	83 c4 10             	add    $0x10,%esp
  while(*path == '/')
8010202f:	80 3f 2f             	cmpb   $0x2f,(%edi)
80102032:	75 14                	jne    80102048 <namex+0xc8>
80102034:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80102038:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010203f:	00 
    path++;
80102040:	83 c3 01             	add    $0x1,%ebx
  while(*path == '/')
80102043:	80 3b 2f             	cmpb   $0x2f,(%ebx)
80102046:	74 f8                	je     80102040 <namex+0xc0>

  while((path = skipelem(path, name)) != 0){
    ilock(ip);
80102048:	83 ec 0c             	sub    $0xc,%esp
8010204b:	56                   	push   %esi
8010204c:	e8 ef f8 ff ff       	call   80101940 <ilock>
    if(ip->type != T_DIR){
80102051:	83 c4 10             	add    $0x10,%esp
80102054:	66 83 7e 50 01       	cmpw   $0x1,0x50(%esi)
80102059:	0f 85 bd 00 00 00    	jne    8010211c <namex+0x19c>
      iunlockput(ip);
      return 0;
    }
    if(nameiparent && *path == '\0'){
8010205f:	8b 45 dc             	mov    -0x24(%ebp),%eax
80102062:	85 c0                	test   %eax,%eax
80102064:	74 09                	je     8010206f <namex+0xef>
80102066:	80 3b 00             	cmpb   $0x0,(%ebx)
80102069:	0f 84 fd 00 00 00    	je     8010216c <namex+0x1ec>
      // Stop one level early.
      iunlock(ip);
      return ip;
    }
    if((next = dirlookup(ip, name, 0)) == 0){
8010206f:	83 ec 04             	sub    $0x4,%esp
80102072:	6a 00                	push   $0x0
80102074:	ff 75 e4             	push   -0x1c(%ebp)
80102077:	56                   	push   %esi
80102078:	e8 43 fe ff ff       	call   80101ec0 <dirlookup>
8010207d:	83 c4 10             	add    $0x10,%esp
80102080:	89 c7                	mov    %eax,%edi
80102082:	85 c0                	test   %eax,%eax
80102084:	0f 84 92 00 00 00    	je     8010211c <namex+0x19c>
  if(ip == 0 || !holdingsleep(&ip->lock) || ip->ref < 1)
8010208a:	83 ec 0c             	sub    $0xc,%esp
8010208d:	8d 4e 0c             	lea    0xc(%esi),%ecx
80102090:	51                   	push   %ecx
80102091:	89 4d e0             	mov    %ecx,-0x20(%ebp)
80102094:	e8 c7 25 00 00       	call   80104660 <holdingsleep>
80102099:	83 c4 10             	add    $0x10,%esp
8010209c:	85 c0                	test   %eax,%eax
8010209e:	0f 84 08 01 00 00    	je     801021ac <namex+0x22c>
801020a4:	8b 56 08             	mov    0x8(%esi),%edx
801020a7:	85 d2                	test   %edx,%edx
801020a9:	0f 8e fd 00 00 00    	jle    801021ac <namex+0x22c>
  releasesleep(&ip->lock);
801020af:	8b 4d e0             	mov    -0x20(%ebp),%ecx
801020b2:	83 ec 0c             	sub    $0xc,%esp
801020b5:	51                   	push   %ecx
801020b6:	e8 65 25 00 00       	call   80104620 <releasesleep>
  iput(ip);
801020bb:	89 34 24             	mov    %esi,(%esp)
      iunlockput(ip);
      return 0;
    }
    iunlockput(ip);
    ip = next;
801020be:	89 fe                	mov    %edi,%esi
  iput(ip);
801020c0:	e8 cb f9 ff ff       	call   80101a90 <iput>
801020c5:	83 c4 10             	add    $0x10,%esp
  while(*path == '/')
801020c8:	e9 06 ff ff ff       	jmp    80101fd3 <namex+0x53>
801020cd:	8d 76 00             	lea    0x0(%esi),%esi
    name[len] = 0;
801020d0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
801020d3:	01 c2                	add    %eax,%edx
801020d5:	89 55 e0             	mov    %edx,-0x20(%ebp)
    memmove(name, s, len);
801020d8:	83 ec 04             	sub    $0x4,%esp
801020db:	50                   	push   %eax
801020dc:	53                   	push   %ebx
    name[len] = 0;
801020dd:	89 fb                	mov    %edi,%ebx
    memmove(name, s, len);
801020df:	ff 75 e4             	push   -0x1c(%ebp)
801020e2:	e8 a9 29 00 00       	call   80104a90 <memmove>
    name[len] = 0;
801020e7:	8b 45 e0             	mov    -0x20(%ebp),%eax
801020ea:	83 c4 10             	add    $0x10,%esp
801020ed:	c6 00 00             	movb   $0x0,(%eax)
801020f0:	e9 3a ff ff ff       	jmp    8010202f <namex+0xaf>
801020f5:	8d 76 00             	lea    0x0(%esi),%esi
  }
  if(nameiparent){
801020f8:	8b 45 dc             	mov    -0x24(%ebp),%eax
801020fb:	85 c0                	test   %eax,%eax
801020fd:	0f 85 99 00 00 00    	jne    8010219c <namex+0x21c>
    iput(ip);
    return 0;
  }
  return ip;
}
80102103:	8d 65 f4             	lea    -0xc(%ebp),%esp
80102106:	89 f0                	mov    %esi,%eax
80102108:	5b                   	pop    %ebx
80102109:	5e                   	pop    %esi
8010210a:	5f                   	pop    %edi
8010210b:	5d                   	pop    %ebp
8010210c:	c3                   	ret
8010210d:	8d 76 00             	lea    0x0(%esi),%esi
  while(*path != '/' && *path != 0)
80102110:	8b 45 e4             	mov    -0x1c(%ebp),%eax
80102113:	89 df                	mov    %ebx,%edi
80102115:	89 45 e0             	mov    %eax,-0x20(%ebp)
80102118:	31 c0                	xor    %eax,%eax
8010211a:	eb bc                	jmp    801020d8 <namex+0x158>
  if(ip == 0 || !holdingsleep(&ip->lock) || ip->ref < 1)
8010211c:	83 ec 0c             	sub    $0xc,%esp
8010211f:	8d 5e 0c             	lea    0xc(%esi),%ebx
80102122:	53                   	push   %ebx
80102123:	e8 38 25 00 00       	call   80104660 <holdingsleep>
80102128:	83 c4 10             	add    $0x10,%esp
8010212b:	85 c0                	test   %eax,%eax
8010212d:	74 7d                	je     801021ac <namex+0x22c>
8010212f:	8b 4e 08             	mov    0x8(%esi),%ecx
80102132:	85 c9                	test   %ecx,%ecx
80102134:	7e 76                	jle    801021ac <namex+0x22c>
  releasesleep(&ip->lock);
80102136:	83 ec 0c             	sub    $0xc,%esp
80102139:	53                   	push   %ebx
8010213a:	e8 e1 24 00 00       	call   80104620 <releasesleep>
  iput(ip);
8010213f:	89 34 24             	mov    %esi,(%esp)
      return 0;
80102142:	31 f6                	xor    %esi,%esi
  iput(ip);
80102144:	e8 47 f9 ff ff       	call   80101a90 <iput>
      return 0;
80102149:	83 c4 10             	add    $0x10,%esp
}
8010214c:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010214f:	89 f0                	mov    %esi,%eax
80102151:	5b                   	pop    %ebx
80102152:	5e                   	pop    %esi
80102153:	5f                   	pop    %edi
80102154:	5d                   	pop    %ebp
80102155:	c3                   	ret
    ip = iget(ROOTDEV, ROOTINO);
80102156:	ba 01 00 00 00       	mov    $0x1,%edx
8010215b:	b8 01 00 00 00       	mov    $0x1,%eax
80102160:	e8 eb f0 ff ff       	call   80101250 <iget>
80102165:	89 c6                	mov    %eax,%esi
80102167:	e9 67 fe ff ff       	jmp    80101fd3 <namex+0x53>
  if(ip == 0 || !holdingsleep(&ip->lock) || ip->ref < 1)
8010216c:	83 ec 0c             	sub    $0xc,%esp
8010216f:	8d 5e 0c             	lea    0xc(%esi),%ebx
80102172:	53                   	push   %ebx
80102173:	e8 e8 24 00 00       	call   80104660 <holdingsleep>
80102178:	83 c4 10             	add    $0x10,%esp
8010217b:	85 c0                	test   %eax,%eax
8010217d:	74 2d                	je     801021ac <namex+0x22c>
8010217f:	8b 7e 08             	mov    0x8(%esi),%edi
80102182:	85 ff                	test   %edi,%edi
80102184:	7e 26                	jle    801021ac <namex+0x22c>
  releasesleep(&ip->lock);
80102186:	83 ec 0c             	sub    $0xc,%esp
80102189:	53                   	push   %ebx
8010218a:	e8 91 24 00 00       	call   80104620 <releasesleep>
}
8010218f:	83 c4 10             	add    $0x10,%esp
}
80102192:	8d 65 f4             	lea    -0xc(%ebp),%esp
80102195:	89 f0                	mov    %esi,%eax
80102197:	5b                   	pop    %ebx
80102198:	5e                   	pop    %esi
80102199:	5f                   	pop    %edi
8010219a:	5d                   	pop    %ebp
8010219b:	c3                   	ret
    iput(ip);
8010219c:	83 ec 0c             	sub    $0xc,%esp
8010219f:	56                   	push   %esi
      return 0;
801021a0:	31 f6                	xor    %esi,%esi
    iput(ip);
801021a2:	e8 e9 f8 ff ff       	call   80101a90 <iput>
    return 0;
801021a7:	83 c4 10             	add    $0x10,%esp
801021aa:	eb a0                	jmp    8010214c <namex+0x1cc>
    panic("iunlock");
801021ac:	83 ec 0c             	sub    $0xc,%esp
801021af:	68 72 76 10 80       	push   $0x80107672
801021b4:	e8 e7 e1 ff ff       	call   801003a0 <panic>
801021b9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

801021c0 <dirlink>:
{
801021c0:	55                   	push   %ebp
801021c1:	89 e5                	mov    %esp,%ebp
801021c3:	57                   	push   %edi
801021c4:	56                   	push   %esi
801021c5:	53                   	push   %ebx
801021c6:	83 ec 20             	sub    $0x20,%esp
801021c9:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if((ip = dirlookup(dp, name, 0)) != 0){
801021cc:	6a 00                	push   $0x0
801021ce:	ff 75 0c             	push   0xc(%ebp)
801021d1:	53                   	push   %ebx
801021d2:	e8 e9 fc ff ff       	call   80101ec0 <dirlookup>
801021d7:	83 c4 10             	add    $0x10,%esp
801021da:	85 c0                	test   %eax,%eax
801021dc:	75 67                	jne    80102245 <dirlink+0x85>
  for(off = 0; off < dp->size; off += sizeof(de)){
801021de:	8b 7b 58             	mov    0x58(%ebx),%edi
801021e1:	8d 75 d8             	lea    -0x28(%ebp),%esi
801021e4:	85 ff                	test   %edi,%edi
801021e6:	74 29                	je     80102211 <dirlink+0x51>
801021e8:	31 ff                	xor    %edi,%edi
801021ea:	8d 75 d8             	lea    -0x28(%ebp),%esi
801021ed:	eb 09                	jmp    801021f8 <dirlink+0x38>
801021ef:	90                   	nop
801021f0:	83 c7 10             	add    $0x10,%edi
801021f3:	3b 7b 58             	cmp    0x58(%ebx),%edi
801021f6:	73 19                	jae    80102211 <dirlink+0x51>
    if(readi(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
801021f8:	6a 10                	push   $0x10
801021fa:	57                   	push   %edi
801021fb:	56                   	push   %esi
801021fc:	53                   	push   %ebx
801021fd:	e8 7e fa ff ff       	call   80101c80 <readi>
80102202:	83 c4 10             	add    $0x10,%esp
80102205:	83 f8 10             	cmp    $0x10,%eax
80102208:	75 4e                	jne    80102258 <dirlink+0x98>
    if(de.inum == 0)
8010220a:	66 83 7d d8 00       	cmpw   $0x0,-0x28(%ebp)
8010220f:	75 df                	jne    801021f0 <dirlink+0x30>
  strncpy(de.name, name, DIRSIZ);
80102211:	83 ec 04             	sub    $0x4,%esp
80102214:	8d 45 da             	lea    -0x26(%ebp),%eax
80102217:	6a 0e                	push   $0xe
80102219:	ff 75 0c             	push   0xc(%ebp)
8010221c:	50                   	push   %eax
8010221d:	e8 2e 29 00 00       	call   80104b50 <strncpy>
  de.inum = inum;
80102222:	8b 45 10             	mov    0x10(%ebp),%eax
80102225:	66 89 45 d8          	mov    %ax,-0x28(%ebp)
  if(writei(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
80102229:	6a 10                	push   $0x10
8010222b:	57                   	push   %edi
8010222c:	56                   	push   %esi
8010222d:	53                   	push   %ebx
8010222e:	e8 4d fb ff ff       	call   80101d80 <writei>
80102233:	83 c4 20             	add    $0x20,%esp
80102236:	83 f8 10             	cmp    $0x10,%eax
80102239:	75 2a                	jne    80102265 <dirlink+0xa5>
  return 0;
8010223b:	31 c0                	xor    %eax,%eax
}
8010223d:	8d 65 f4             	lea    -0xc(%ebp),%esp
80102240:	5b                   	pop    %ebx
80102241:	5e                   	pop    %esi
80102242:	5f                   	pop    %edi
80102243:	5d                   	pop    %ebp
80102244:	c3                   	ret
    iput(ip);
80102245:	83 ec 0c             	sub    $0xc,%esp
80102248:	50                   	push   %eax
80102249:	e8 42 f8 ff ff       	call   80101a90 <iput>
    return -1;
8010224e:	83 c4 10             	add    $0x10,%esp
80102251:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80102256:	eb e5                	jmp    8010223d <dirlink+0x7d>
      panic("dirlink read");
80102258:	83 ec 0c             	sub    $0xc,%esp
8010225b:	68 9b 76 10 80       	push   $0x8010769b
80102260:	e8 3b e1 ff ff       	call   801003a0 <panic>
    panic("dirlink");
80102265:	83 ec 0c             	sub    $0xc,%esp
80102268:	68 f7 78 10 80       	push   $0x801078f7
8010226d:	e8 2e e1 ff ff       	call   801003a0 <panic>
80102272:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80102278:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010227f:	00 

80102280 <namei>:

struct inode*
namei(char *path)
{
80102280:	55                   	push   %ebp
  char name[DIRSIZ];
  return namex(path, 0, name);
80102281:	31 d2                	xor    %edx,%edx
{
80102283:	89 e5                	mov    %esp,%ebp
80102285:	83 ec 18             	sub    $0x18,%esp
  return namex(path, 0, name);
80102288:	8b 45 08             	mov    0x8(%ebp),%eax
8010228b:	8d 4d ea             	lea    -0x16(%ebp),%ecx
8010228e:	e8 ed fc ff ff       	call   80101f80 <namex>
}
80102293:	c9                   	leave
80102294:	c3                   	ret
80102295:	8d 76 00             	lea    0x0(%esi),%esi
80102298:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010229f:	00 

801022a0 <nameiparent>:

struct inode*
nameiparent(char *path, char *name)
{
801022a0:	55                   	push   %ebp
  return namex(path, 1, name);
801022a1:	ba 01 00 00 00       	mov    $0x1,%edx
{
801022a6:	89 e5                	mov    %esp,%ebp
  return namex(path, 1, name);
801022a8:	8b 4d 0c             	mov    0xc(%ebp),%ecx
801022ab:	8b 45 08             	mov    0x8(%ebp),%eax
}
801022ae:	5d                   	pop    %ebp
  return namex(path, 1, name);
801022af:	e9 cc fc ff ff       	jmp    80101f80 <namex>
801022b4:	66 90                	xchg   %ax,%ax
801022b6:	66 90                	xchg   %ax,%ax
801022b8:	66 90                	xchg   %ax,%ax
801022ba:	66 90                	xchg   %ax,%ax
801022bc:	66 90                	xchg   %ax,%ax
801022be:	66 90                	xchg   %ax,%ax

801022c0 <idestart>:
}

// Start the request for b.  Caller must hold idelock.
static void
idestart(struct buf *b)
{
801022c0:	55                   	push   %ebp
801022c1:	89 e5                	mov    %esp,%ebp
801022c3:	57                   	push   %edi
801022c4:	56                   	push   %esi
801022c5:	53                   	push   %ebx
801022c6:	83 ec 0c             	sub    $0xc,%esp
  if(b == 0)
801022c9:	85 c0                	test   %eax,%eax
801022cb:	0f 84 ac 00 00 00    	je     8010237d <idestart+0xbd>
    panic("idestart");
  if(b->blockno >= FSSIZE)
801022d1:	8b 70 08             	mov    0x8(%eax),%esi
801022d4:	89 c3                	mov    %eax,%ebx
801022d6:	81 fe 1f 4e 00 00    	cmp    $0x4e1f,%esi
801022dc:	0f 87 8e 00 00 00    	ja     80102370 <idestart+0xb0>
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801022e2:	b9 f7 01 00 00       	mov    $0x1f7,%ecx
801022e7:	90                   	nop
801022e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801022ef:	00 
801022f0:	89 ca                	mov    %ecx,%edx
801022f2:	ec                   	in     (%dx),%al
  while(((r = inb(0x1f7)) & (IDE_BSY|IDE_DRDY)) != IDE_DRDY)
801022f3:	83 e0 c0             	and    $0xffffffc0,%eax
801022f6:	3c 40                	cmp    $0x40,%al
801022f8:	75 f6                	jne    801022f0 <idestart+0x30>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801022fa:	ba f6 03 00 00       	mov    $0x3f6,%edx
801022ff:	31 c0                	xor    %eax,%eax
80102301:	ee                   	out    %al,(%dx)
80102302:	b8 01 00 00 00       	mov    $0x1,%eax
80102307:	ba f2 01 00 00       	mov    $0x1f2,%edx
8010230c:	ee                   	out    %al,(%dx)
8010230d:	ba f3 01 00 00       	mov    $0x1f3,%edx
80102312:	89 f0                	mov    %esi,%eax
80102314:	ee                   	out    %al,(%dx)

  idewait(0);
  outb(0x3f6, 0);  // generate interrupt
  outb(0x1f2, sector_per_block);  // number of sectors
  outb(0x1f3, sector & 0xff);
  outb(0x1f4, (sector >> 8) & 0xff);
80102315:	89 f0                	mov    %esi,%eax
80102317:	ba f4 01 00 00       	mov    $0x1f4,%edx
8010231c:	c1 f8 08             	sar    $0x8,%eax
8010231f:	ee                   	out    %al,(%dx)
80102320:	ba f5 01 00 00       	mov    $0x1f5,%edx
80102325:	31 c0                	xor    %eax,%eax
80102327:	ee                   	out    %al,(%dx)
  outb(0x1f5, (sector >> 16) & 0xff);
  outb(0x1f6, 0xe0 | ((b->dev&1)<<4) | ((sector>>24)&0x0f));
80102328:	0f b6 43 04          	movzbl 0x4(%ebx),%eax
8010232c:	ba f6 01 00 00       	mov    $0x1f6,%edx
80102331:	c1 e0 04             	shl    $0x4,%eax
80102334:	83 e0 10             	and    $0x10,%eax
80102337:	83 c8 e0             	or     $0xffffffe0,%eax
8010233a:	ee                   	out    %al,(%dx)
  if(b->flags & B_DIRTY){
8010233b:	f6 03 04             	testb  $0x4,(%ebx)
8010233e:	75 10                	jne    80102350 <idestart+0x90>
80102340:	b8 20 00 00 00       	mov    $0x20,%eax
80102345:	89 ca                	mov    %ecx,%edx
80102347:	ee                   	out    %al,(%dx)
    outb(0x1f7, write_cmd);
    outsl(0x1f0, b->data, BSIZE/4);
  } else {
    outb(0x1f7, read_cmd);
  }
}
80102348:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010234b:	5b                   	pop    %ebx
8010234c:	5e                   	pop    %esi
8010234d:	5f                   	pop    %edi
8010234e:	5d                   	pop    %ebp
8010234f:	c3                   	ret
80102350:	b8 30 00 00 00       	mov    $0x30,%eax
80102355:	89 ca                	mov    %ecx,%edx
80102357:	ee                   	out    %al,(%dx)
  asm volatile("cld; rep outsl" :
80102358:	b9 80 00 00 00       	mov    $0x80,%ecx
    outsl(0x1f0, b->data, BSIZE/4);
8010235d:	8d 73 5c             	lea    0x5c(%ebx),%esi
80102360:	ba f0 01 00 00       	mov    $0x1f0,%edx
80102365:	fc                   	cld
80102366:	f3 6f                	rep outsl %ds:(%esi),(%dx)
}
80102368:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010236b:	5b                   	pop    %ebx
8010236c:	5e                   	pop    %esi
8010236d:	5f                   	pop    %edi
8010236e:	5d                   	pop    %ebp
8010236f:	c3                   	ret
    panic("incorrect blockno");
80102370:	83 ec 0c             	sub    $0xc,%esp
80102373:	68 b1 76 10 80       	push   $0x801076b1
80102378:	e8 23 e0 ff ff       	call   801003a0 <panic>
    panic("idestart");
8010237d:	83 ec 0c             	sub    $0xc,%esp
80102380:	68 a8 76 10 80       	push   $0x801076a8
80102385:	e8 16 e0 ff ff       	call   801003a0 <panic>
8010238a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80102390 <ideinit>:
{
80102390:	55                   	push   %ebp
80102391:	89 e5                	mov    %esp,%ebp
80102393:	83 ec 10             	sub    $0x10,%esp
  initlock(&idelock, "ide");
80102396:	68 c3 76 10 80       	push   $0x801076c3
8010239b:	68 20 16 11 80       	push   $0x80111620
801023a0:	e8 1b 23 00 00       	call   801046c0 <initlock>
  ioapicenable(IRQ_IDE, ncpu - 1);
801023a5:	58                   	pop    %eax
801023a6:	a1 a4 17 11 80       	mov    0x801117a4,%eax
801023ab:	5a                   	pop    %edx
801023ac:	83 e8 01             	sub    $0x1,%eax
801023af:	50                   	push   %eax
801023b0:	6a 0e                	push   $0xe
801023b2:	e8 c9 02 00 00       	call   80102680 <ioapicenable>
  while(((r = inb(0x1f7)) & (IDE_BSY|IDE_DRDY)) != IDE_DRDY)
801023b7:	83 c4 10             	add    $0x10,%esp
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801023ba:	ba f7 01 00 00       	mov    $0x1f7,%edx
801023bf:	90                   	nop
801023c0:	ec                   	in     (%dx),%al
801023c1:	83 e0 c0             	and    $0xffffffc0,%eax
801023c4:	3c 40                	cmp    $0x40,%al
801023c6:	75 f8                	jne    801023c0 <ideinit+0x30>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801023c8:	b8 f0 ff ff ff       	mov    $0xfffffff0,%eax
801023cd:	ba f6 01 00 00       	mov    $0x1f6,%edx
801023d2:	ee                   	out    %al,(%dx)
801023d3:	b9 e8 03 00 00       	mov    $0x3e8,%ecx
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801023d8:	ba f7 01 00 00       	mov    $0x1f7,%edx
801023dd:	eb 06                	jmp    801023e5 <ideinit+0x55>
801023df:	90                   	nop
  for(i=0; i<1000; i++){
801023e0:	83 e9 01             	sub    $0x1,%ecx
801023e3:	74 0f                	je     801023f4 <ideinit+0x64>
801023e5:	ec                   	in     (%dx),%al
    if(inb(0x1f7) != 0){
801023e6:	84 c0                	test   %al,%al
801023e8:	74 f6                	je     801023e0 <ideinit+0x50>
      havedisk1 = 1;
801023ea:	c7 05 00 16 11 80 01 	movl   $0x1,0x80111600
801023f1:	00 00 00 
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801023f4:	b8 e0 ff ff ff       	mov    $0xffffffe0,%eax
801023f9:	ba f6 01 00 00       	mov    $0x1f6,%edx
801023fe:	ee                   	out    %al,(%dx)
}
801023ff:	c9                   	leave
80102400:	c3                   	ret
80102401:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80102408:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010240f:	00 

80102410 <ideintr>:

// Interrupt handler.
void
ideintr(void)
{
80102410:	55                   	push   %ebp
80102411:	89 e5                	mov    %esp,%ebp
80102413:	57                   	push   %edi
80102414:	56                   	push   %esi
80102415:	53                   	push   %ebx
80102416:	83 ec 18             	sub    $0x18,%esp
  struct buf *b;

  // First queued buffer is the active request.
  acquire(&idelock);
80102419:	68 20 16 11 80       	push   $0x80111620
8010241e:	e8 bd 24 00 00       	call   801048e0 <acquire>

  if((b = idequeue) == 0){
80102423:	8b 1d 04 16 11 80    	mov    0x80111604,%ebx
80102429:	83 c4 10             	add    $0x10,%esp
8010242c:	85 db                	test   %ebx,%ebx
8010242e:	74 63                	je     80102493 <ideintr+0x83>
    release(&idelock);
    return;
  }
  idequeue = b->qnext;
80102430:	8b 43 58             	mov    0x58(%ebx),%eax
80102433:	a3 04 16 11 80       	mov    %eax,0x80111604

  // Read data if needed.
  if(!(b->flags & B_DIRTY) && idewait(1) >= 0)
80102438:	8b 33                	mov    (%ebx),%esi
8010243a:	f7 c6 04 00 00 00    	test   $0x4,%esi
80102440:	75 2f                	jne    80102471 <ideintr+0x61>
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102442:	ba f7 01 00 00       	mov    $0x1f7,%edx
80102447:	90                   	nop
80102448:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010244f:	00 
80102450:	ec                   	in     (%dx),%al
  while(((r = inb(0x1f7)) & (IDE_BSY|IDE_DRDY)) != IDE_DRDY)
80102451:	89 c1                	mov    %eax,%ecx
80102453:	83 e1 c0             	and    $0xffffffc0,%ecx
80102456:	80 f9 40             	cmp    $0x40,%cl
80102459:	75 f5                	jne    80102450 <ideintr+0x40>
  if(checkerr && (r & (IDE_DF|IDE_ERR)) != 0)
8010245b:	a8 21                	test   $0x21,%al
8010245d:	75 12                	jne    80102471 <ideintr+0x61>
  asm volatile("cld; rep insl" :
8010245f:	b9 80 00 00 00       	mov    $0x80,%ecx
80102464:	ba f0 01 00 00       	mov    $0x1f0,%edx
80102469:	8d 7b 5c             	lea    0x5c(%ebx),%edi
8010246c:	fc                   	cld
8010246d:	f3 6d                	rep insl (%dx),%es:(%edi)
    insl(0x1f0, b->data, BSIZE/4);

  // Wake process waiting for this buf.
  b->flags |= B_VALID;
8010246f:	8b 33                	mov    (%ebx),%esi
  b->flags &= ~B_DIRTY;
80102471:	83 e6 fb             	and    $0xfffffffb,%esi
  wakeup(b);
80102474:	83 ec 0c             	sub    $0xc,%esp
  b->flags &= ~B_DIRTY;
80102477:	83 ce 02             	or     $0x2,%esi
8010247a:	89 33                	mov    %esi,(%ebx)
  wakeup(b);
8010247c:	53                   	push   %ebx
8010247d:	e8 4e 1f 00 00       	call   801043d0 <wakeup>

  // Start disk on next buf in queue.
  if(idequeue != 0)
80102482:	a1 04 16 11 80       	mov    0x80111604,%eax
80102487:	83 c4 10             	add    $0x10,%esp
8010248a:	85 c0                	test   %eax,%eax
8010248c:	74 05                	je     80102493 <ideintr+0x83>
    idestart(idequeue);
8010248e:	e8 2d fe ff ff       	call   801022c0 <idestart>
    release(&idelock);
80102493:	83 ec 0c             	sub    $0xc,%esp
80102496:	68 20 16 11 80       	push   $0x80111620
8010249b:	e8 e0 23 00 00       	call   80104880 <release>

  release(&idelock);
}
801024a0:	8d 65 f4             	lea    -0xc(%ebp),%esp
801024a3:	5b                   	pop    %ebx
801024a4:	5e                   	pop    %esi
801024a5:	5f                   	pop    %edi
801024a6:	5d                   	pop    %ebp
801024a7:	c3                   	ret
801024a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801024af:	00 

801024b0 <iderw>:
// Sync buf with disk.
// If B_DIRTY is set, write buf to disk, clear B_DIRTY, set B_VALID.
// Else if B_VALID is not set, read buf from disk, set B_VALID.
void
iderw(struct buf *b)
{
801024b0:	55                   	push   %ebp
801024b1:	89 e5                	mov    %esp,%ebp
801024b3:	53                   	push   %ebx
801024b4:	83 ec 10             	sub    $0x10,%esp
801024b7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  struct buf **pp;

  if(!holdingsleep(&b->lock))
801024ba:	8d 43 0c             	lea    0xc(%ebx),%eax
801024bd:	50                   	push   %eax
801024be:	e8 9d 21 00 00       	call   80104660 <holdingsleep>
801024c3:	83 c4 10             	add    $0x10,%esp
801024c6:	85 c0                	test   %eax,%eax
801024c8:	0f 84 c3 00 00 00    	je     80102591 <iderw+0xe1>
    panic("iderw: buf not locked");
  if((b->flags & (B_VALID|B_DIRTY)) == B_VALID)
801024ce:	8b 03                	mov    (%ebx),%eax
801024d0:	83 e0 06             	and    $0x6,%eax
801024d3:	83 f8 02             	cmp    $0x2,%eax
801024d6:	0f 84 a8 00 00 00    	je     80102584 <iderw+0xd4>
    panic("iderw: nothing to do");
  if(b->dev != 0 && !havedisk1)
801024dc:	8b 53 04             	mov    0x4(%ebx),%edx
801024df:	85 d2                	test   %edx,%edx
801024e1:	74 0d                	je     801024f0 <iderw+0x40>
801024e3:	a1 00 16 11 80       	mov    0x80111600,%eax
801024e8:	85 c0                	test   %eax,%eax
801024ea:	0f 84 87 00 00 00    	je     80102577 <iderw+0xc7>
    panic("iderw: ide disk 1 not present");

  acquire(&idelock);  //DOC:acquire-lock
801024f0:	83 ec 0c             	sub    $0xc,%esp
801024f3:	68 20 16 11 80       	push   $0x80111620
801024f8:	e8 e3 23 00 00       	call   801048e0 <acquire>

  // Append b to idequeue.
  b->qnext = 0;
  for(pp=&idequeue; *pp; pp=&(*pp)->qnext)  //DOC:insert-queue
801024fd:	a1 04 16 11 80       	mov    0x80111604,%eax
  b->qnext = 0;
80102502:	c7 43 58 00 00 00 00 	movl   $0x0,0x58(%ebx)
  for(pp=&idequeue; *pp; pp=&(*pp)->qnext)  //DOC:insert-queue
80102509:	83 c4 10             	add    $0x10,%esp
8010250c:	85 c0                	test   %eax,%eax
8010250e:	74 60                	je     80102570 <iderw+0xc0>
80102510:	89 c2                	mov    %eax,%edx
80102512:	8b 40 58             	mov    0x58(%eax),%eax
80102515:	85 c0                	test   %eax,%eax
80102517:	75 f7                	jne    80102510 <iderw+0x60>
80102519:	83 c2 58             	add    $0x58,%edx
    ;
  *pp = b;
8010251c:	89 1a                	mov    %ebx,(%edx)

  // Start disk if necessary.
  if(idequeue == b)
8010251e:	39 1d 04 16 11 80    	cmp    %ebx,0x80111604
80102524:	74 3a                	je     80102560 <iderw+0xb0>
    idestart(b);

  // Wait for request to finish.
  while((b->flags & (B_VALID|B_DIRTY)) != B_VALID){
80102526:	8b 03                	mov    (%ebx),%eax
80102528:	83 e0 06             	and    $0x6,%eax
8010252b:	83 f8 02             	cmp    $0x2,%eax
8010252e:	74 1b                	je     8010254b <iderw+0x9b>
    sleep(b, &idelock);
80102530:	83 ec 08             	sub    $0x8,%esp
80102533:	68 20 16 11 80       	push   $0x80111620
80102538:	53                   	push   %ebx
80102539:	e8 d2 1d 00 00       	call   80104310 <sleep>
  while((b->flags & (B_VALID|B_DIRTY)) != B_VALID){
8010253e:	8b 03                	mov    (%ebx),%eax
80102540:	83 c4 10             	add    $0x10,%esp
80102543:	83 e0 06             	and    $0x6,%eax
80102546:	83 f8 02             	cmp    $0x2,%eax
80102549:	75 e5                	jne    80102530 <iderw+0x80>
  }


  release(&idelock);
8010254b:	c7 45 08 20 16 11 80 	movl   $0x80111620,0x8(%ebp)
}
80102552:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102555:	c9                   	leave
  release(&idelock);
80102556:	e9 25 23 00 00       	jmp    80104880 <release>
8010255b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    idestart(b);
80102560:	89 d8                	mov    %ebx,%eax
80102562:	e8 59 fd ff ff       	call   801022c0 <idestart>
80102567:	eb bd                	jmp    80102526 <iderw+0x76>
80102569:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  for(pp=&idequeue; *pp; pp=&(*pp)->qnext)  //DOC:insert-queue
80102570:	ba 04 16 11 80       	mov    $0x80111604,%edx
80102575:	eb a5                	jmp    8010251c <iderw+0x6c>
    panic("iderw: ide disk 1 not present");
80102577:	83 ec 0c             	sub    $0xc,%esp
8010257a:	68 f2 76 10 80       	push   $0x801076f2
8010257f:	e8 1c de ff ff       	call   801003a0 <panic>
    panic("iderw: nothing to do");
80102584:	83 ec 0c             	sub    $0xc,%esp
80102587:	68 dd 76 10 80       	push   $0x801076dd
8010258c:	e8 0f de ff ff       	call   801003a0 <panic>
    panic("iderw: buf not locked");
80102591:	83 ec 0c             	sub    $0xc,%esp
80102594:	68 c7 76 10 80       	push   $0x801076c7
80102599:	e8 02 de ff ff       	call   801003a0 <panic>
8010259e:	66 90                	xchg   %ax,%ax
801025a0:	66 90                	xchg   %ax,%ax
801025a2:	66 90                	xchg   %ax,%ax
801025a4:	66 90                	xchg   %ax,%ax
801025a6:	66 90                	xchg   %ax,%ax
801025a8:	66 90                	xchg   %ax,%ax
801025aa:	66 90                	xchg   %ax,%ax
801025ac:	66 90                	xchg   %ax,%ax
801025ae:	66 90                	xchg   %ax,%ax
801025b0:	66 90                	xchg   %ax,%ax
801025b2:	66 90                	xchg   %ax,%ax
801025b4:	66 90                	xchg   %ax,%ax
801025b6:	66 90                	xchg   %ax,%ax
801025b8:	66 90                	xchg   %ax,%ax
801025ba:	66 90                	xchg   %ax,%ax
801025bc:	66 90                	xchg   %ax,%ax
801025be:	66 90                	xchg   %ax,%ax

801025c0 <ioapicinit>:
  ioapic->data = data;
}

void
ioapicinit(void)
{
801025c0:	55                   	push   %ebp
801025c1:	89 e5                	mov    %esp,%ebp
801025c3:	56                   	push   %esi
801025c4:	53                   	push   %ebx
  int i, id, maxintr;

  ioapic = (volatile struct ioapic*)IOAPIC;
801025c5:	c7 05 54 16 11 80 00 	movl   $0xfec00000,0x80111654
801025cc:	00 c0 fe 
  ioapic->reg = reg;
801025cf:	c7 05 00 00 c0 fe 01 	movl   $0x1,0xfec00000
801025d6:	00 00 00 
  return ioapic->data;
801025d9:	8b 15 54 16 11 80    	mov    0x80111654,%edx
801025df:	8b 72 10             	mov    0x10(%edx),%esi
  ioapic->reg = reg;
801025e2:	c7 02 00 00 00 00    	movl   $0x0,(%edx)
  return ioapic->data;
801025e8:	8b 1d 54 16 11 80    	mov    0x80111654,%ebx
  maxintr = (ioapicread(REG_VER) >> 16) & 0xFF;
  id = ioapicread(REG_ID) >> 24;
  if(id != ioapicid)
801025ee:	0f b6 15 a0 17 11 80 	movzbl 0x801117a0,%edx
  maxintr = (ioapicread(REG_VER) >> 16) & 0xFF;
801025f5:	c1 ee 10             	shr    $0x10,%esi
801025f8:	89 f0                	mov    %esi,%eax
801025fa:	0f b6 f0             	movzbl %al,%esi
  return ioapic->data;
801025fd:	8b 43 10             	mov    0x10(%ebx),%eax
  id = ioapicread(REG_ID) >> 24;
80102600:	c1 e8 18             	shr    $0x18,%eax
  if(id != ioapicid)
80102603:	39 c2                	cmp    %eax,%edx
80102605:	74 16                	je     8010261d <ioapicinit+0x5d>
    cprintf("ioapicinit: id isn't equal to ioapicid; not a MP\n");
80102607:	83 ec 0c             	sub    $0xc,%esp
8010260a:	68 ac 7a 10 80       	push   $0x80107aac
8010260f:	e8 bc e0 ff ff       	call   801006d0 <cprintf>
  ioapic->reg = reg;
80102614:	8b 1d 54 16 11 80    	mov    0x80111654,%ebx
8010261a:	83 c4 10             	add    $0x10,%esp
{
8010261d:	ba 10 00 00 00       	mov    $0x10,%edx
80102622:	31 c0                	xor    %eax,%eax
80102624:	eb 1a                	jmp    80102640 <ioapicinit+0x80>
80102626:	66 90                	xchg   %ax,%ax
80102628:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010262f:	00 
80102630:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102637:	00 
80102638:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010263f:	00 
  ioapic->reg = reg;
80102640:	89 13                	mov    %edx,(%ebx)
80102642:	8d 48 20             	lea    0x20(%eax),%ecx
  ioapic->data = data;
80102645:	8b 1d 54 16 11 80    	mov    0x80111654,%ebx

  // Mark all interrupts edge-triggered, active high, disabled,
  // and not routed to any CPUs.
  for(i = 0; i <= maxintr; i++){
8010264b:	83 c0 01             	add    $0x1,%eax
8010264e:	81 c9 00 00 01 00    	or     $0x10000,%ecx
  ioapic->data = data;
80102654:	89 4b 10             	mov    %ecx,0x10(%ebx)
  ioapic->reg = reg;
80102657:	8d 4a 01             	lea    0x1(%edx),%ecx
  for(i = 0; i <= maxintr; i++){
8010265a:	83 c2 02             	add    $0x2,%edx
  ioapic->reg = reg;
8010265d:	89 0b                	mov    %ecx,(%ebx)
  ioapic->data = data;
8010265f:	8b 1d 54 16 11 80    	mov    0x80111654,%ebx
80102665:	c7 43 10 00 00 00 00 	movl   $0x0,0x10(%ebx)
  for(i = 0; i <= maxintr; i++){
8010266c:	39 c6                	cmp    %eax,%esi
8010266e:	7d d0                	jge    80102640 <ioapicinit+0x80>
    ioapicwrite(REG_TABLE+2*i, INT_DISABLED | (T_IRQ0 + i));
    ioapicwrite(REG_TABLE+2*i+1, 0);
  }
}
80102670:	8d 65 f8             	lea    -0x8(%ebp),%esp
80102673:	5b                   	pop    %ebx
80102674:	5e                   	pop    %esi
80102675:	5d                   	pop    %ebp
80102676:	c3                   	ret
80102677:	90                   	nop
80102678:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010267f:	00 

80102680 <ioapicenable>:

void
ioapicenable(int irq, int cpunum)
{
80102680:	55                   	push   %ebp
  ioapic->reg = reg;
80102681:	8b 0d 54 16 11 80    	mov    0x80111654,%ecx
{
80102687:	89 e5                	mov    %esp,%ebp
80102689:	8b 45 08             	mov    0x8(%ebp),%eax
  // Mark interrupt edge-triggered, active high,
  // enabled, and routed to the given cpunum,
  // which happens to be that cpu's APIC ID.
  ioapicwrite(REG_TABLE+2*irq, T_IRQ0 + irq);
8010268c:	8d 50 20             	lea    0x20(%eax),%edx
8010268f:	8d 44 00 10          	lea    0x10(%eax,%eax,1),%eax
  ioapic->reg = reg;
80102693:	89 01                	mov    %eax,(%ecx)
  ioapic->data = data;
80102695:	8b 0d 54 16 11 80    	mov    0x80111654,%ecx
  ioapicwrite(REG_TABLE+2*irq+1, cpunum << 24);
8010269b:	83 c0 01             	add    $0x1,%eax
  ioapic->data = data;
8010269e:	89 51 10             	mov    %edx,0x10(%ecx)
  ioapicwrite(REG_TABLE+2*irq+1, cpunum << 24);
801026a1:	8b 55 0c             	mov    0xc(%ebp),%edx
  ioapic->reg = reg;
801026a4:	89 01                	mov    %eax,(%ecx)
  ioapic->data = data;
801026a6:	a1 54 16 11 80       	mov    0x80111654,%eax
  ioapicwrite(REG_TABLE+2*irq+1, cpunum << 24);
801026ab:	c1 e2 18             	shl    $0x18,%edx
  ioapic->data = data;
801026ae:	89 50 10             	mov    %edx,0x10(%eax)
}
801026b1:	5d                   	pop    %ebp
801026b2:	c3                   	ret
801026b3:	66 90                	xchg   %ax,%ax
801026b5:	66 90                	xchg   %ax,%ax
801026b7:	66 90                	xchg   %ax,%ax
801026b9:	66 90                	xchg   %ax,%ax
801026bb:	66 90                	xchg   %ax,%ax
801026bd:	66 90                	xchg   %ax,%ax
801026bf:	90                   	nop

801026c0 <kfree>:
// which normally should have been returned by a
// call to kalloc().  (The exception is when
// initializing the allocator; see kinit above.)
void
kfree(char *v)
{
801026c0:	55                   	push   %ebp
801026c1:	89 e5                	mov    %esp,%ebp
801026c3:	53                   	push   %ebx
801026c4:	83 ec 04             	sub    $0x4,%esp
801026c7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  struct run *r;

  if((uint)v % PGSIZE || v < end || V2P(v) >= PHYSTOP)
801026ca:	f7 c3 ff 0f 00 00    	test   $0xfff,%ebx
801026d0:	75 76                	jne    80102748 <kfree+0x88>
801026d2:	81 fb f0 54 11 80    	cmp    $0x801154f0,%ebx
801026d8:	72 6e                	jb     80102748 <kfree+0x88>
801026da:	8d 83 00 00 00 80    	lea    -0x80000000(%ebx),%eax
801026e0:	3d ff ff ff 0d       	cmp    $0xdffffff,%eax
801026e5:	77 61                	ja     80102748 <kfree+0x88>
    panic("kfree");

  // Fill with junk to catch dangling refs.
  memset(v, 1, PGSIZE);
801026e7:	83 ec 04             	sub    $0x4,%esp
801026ea:	68 00 10 00 00       	push   $0x1000
801026ef:	6a 01                	push   $0x1
801026f1:	53                   	push   %ebx
801026f2:	e8 09 23 00 00       	call   80104a00 <memset>

  if(kmem.use_lock)
801026f7:	8b 15 94 16 11 80    	mov    0x80111694,%edx
801026fd:	83 c4 10             	add    $0x10,%esp
80102700:	85 d2                	test   %edx,%edx
80102702:	75 1c                	jne    80102720 <kfree+0x60>
    acquire(&kmem.lock);
  r = (struct run*)v;
  r->next = kmem.freelist;
80102704:	a1 98 16 11 80       	mov    0x80111698,%eax
80102709:	89 03                	mov    %eax,(%ebx)
  kmem.freelist = r;
  if(kmem.use_lock)
8010270b:	a1 94 16 11 80       	mov    0x80111694,%eax
  kmem.freelist = r;
80102710:	89 1d 98 16 11 80    	mov    %ebx,0x80111698
  if(kmem.use_lock)
80102716:	85 c0                	test   %eax,%eax
80102718:	75 1e                	jne    80102738 <kfree+0x78>
    release(&kmem.lock);
}
8010271a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
8010271d:	c9                   	leave
8010271e:	c3                   	ret
8010271f:	90                   	nop
    acquire(&kmem.lock);
80102720:	83 ec 0c             	sub    $0xc,%esp
80102723:	68 60 16 11 80       	push   $0x80111660
80102728:	e8 b3 21 00 00       	call   801048e0 <acquire>
8010272d:	83 c4 10             	add    $0x10,%esp
80102730:	eb d2                	jmp    80102704 <kfree+0x44>
80102732:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    release(&kmem.lock);
80102738:	c7 45 08 60 16 11 80 	movl   $0x80111660,0x8(%ebp)
}
8010273f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102742:	c9                   	leave
    release(&kmem.lock);
80102743:	e9 38 21 00 00       	jmp    80104880 <release>
    panic("kfree");
80102748:	83 ec 0c             	sub    $0xc,%esp
8010274b:	68 10 77 10 80       	push   $0x80107710
80102750:	e8 4b dc ff ff       	call   801003a0 <panic>
80102755:	8d 76 00             	lea    0x0(%esi),%esi
80102758:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010275f:	00 

80102760 <freerange>:
{
80102760:	55                   	push   %ebp
80102761:	89 e5                	mov    %esp,%ebp
80102763:	56                   	push   %esi
80102764:	53                   	push   %ebx
  p = (char*)PGROUNDUP((uint)vstart);
80102765:	8b 45 08             	mov    0x8(%ebp),%eax
{
80102768:	8b 75 0c             	mov    0xc(%ebp),%esi
  p = (char*)PGROUNDUP((uint)vstart);
8010276b:	8d 98 ff 0f 00 00    	lea    0xfff(%eax),%ebx
80102771:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102777:	81 c3 00 10 00 00    	add    $0x1000,%ebx
8010277d:	39 de                	cmp    %ebx,%esi
8010277f:	72 2b                	jb     801027ac <freerange+0x4c>
80102781:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80102788:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010278f:	00 
    kfree(p);
80102790:	83 ec 0c             	sub    $0xc,%esp
80102793:	8d 83 00 f0 ff ff    	lea    -0x1000(%ebx),%eax
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102799:	81 c3 00 10 00 00    	add    $0x1000,%ebx
    kfree(p);
8010279f:	50                   	push   %eax
801027a0:	e8 1b ff ff ff       	call   801026c0 <kfree>
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
801027a5:	83 c4 10             	add    $0x10,%esp
801027a8:	39 de                	cmp    %ebx,%esi
801027aa:	73 e4                	jae    80102790 <freerange+0x30>
}
801027ac:	8d 65 f8             	lea    -0x8(%ebp),%esp
801027af:	5b                   	pop    %ebx
801027b0:	5e                   	pop    %esi
801027b1:	5d                   	pop    %ebp
801027b2:	c3                   	ret
801027b3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
801027b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801027bf:	00 

801027c0 <kinit2>:
{
801027c0:	55                   	push   %ebp
801027c1:	89 e5                	mov    %esp,%ebp
801027c3:	56                   	push   %esi
801027c4:	53                   	push   %ebx
  p = (char*)PGROUNDUP((uint)vstart);
801027c5:	8b 45 08             	mov    0x8(%ebp),%eax
{
801027c8:	8b 75 0c             	mov    0xc(%ebp),%esi
  p = (char*)PGROUNDUP((uint)vstart);
801027cb:	8d 98 ff 0f 00 00    	lea    0xfff(%eax),%ebx
801027d1:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
801027d7:	81 c3 00 10 00 00    	add    $0x1000,%ebx
801027dd:	39 de                	cmp    %ebx,%esi
801027df:	72 2b                	jb     8010280c <kinit2+0x4c>
801027e1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
801027e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801027ef:	00 
    kfree(p);
801027f0:	83 ec 0c             	sub    $0xc,%esp
801027f3:	8d 83 00 f0 ff ff    	lea    -0x1000(%ebx),%eax
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
801027f9:	81 c3 00 10 00 00    	add    $0x1000,%ebx
    kfree(p);
801027ff:	50                   	push   %eax
80102800:	e8 bb fe ff ff       	call   801026c0 <kfree>
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102805:	83 c4 10             	add    $0x10,%esp
80102808:	39 de                	cmp    %ebx,%esi
8010280a:	73 e4                	jae    801027f0 <kinit2+0x30>
  kmem.use_lock = 1;
8010280c:	c7 05 94 16 11 80 01 	movl   $0x1,0x80111694
80102813:	00 00 00 
}
80102816:	8d 65 f8             	lea    -0x8(%ebp),%esp
80102819:	5b                   	pop    %ebx
8010281a:	5e                   	pop    %esi
8010281b:	5d                   	pop    %ebp
8010281c:	c3                   	ret
8010281d:	8d 76 00             	lea    0x0(%esi),%esi

80102820 <kinit1>:
{
80102820:	55                   	push   %ebp
80102821:	89 e5                	mov    %esp,%ebp
80102823:	56                   	push   %esi
80102824:	53                   	push   %ebx
80102825:	8b 75 0c             	mov    0xc(%ebp),%esi
  initlock(&kmem.lock, "kmem");
80102828:	83 ec 08             	sub    $0x8,%esp
8010282b:	68 16 77 10 80       	push   $0x80107716
80102830:	68 60 16 11 80       	push   $0x80111660
80102835:	e8 86 1e 00 00       	call   801046c0 <initlock>
  p = (char*)PGROUNDUP((uint)vstart);
8010283a:	8b 45 08             	mov    0x8(%ebp),%eax
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
8010283d:	83 c4 10             	add    $0x10,%esp
  kmem.use_lock = 0;
80102840:	c7 05 94 16 11 80 00 	movl   $0x0,0x80111694
80102847:	00 00 00 
  p = (char*)PGROUNDUP((uint)vstart);
8010284a:	8d 98 ff 0f 00 00    	lea    0xfff(%eax),%ebx
80102850:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102856:	81 c3 00 10 00 00    	add    $0x1000,%ebx
8010285c:	39 de                	cmp    %ebx,%esi
8010285e:	72 1c                	jb     8010287c <kinit1+0x5c>
    kfree(p);
80102860:	83 ec 0c             	sub    $0xc,%esp
80102863:	8d 83 00 f0 ff ff    	lea    -0x1000(%ebx),%eax
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102869:	81 c3 00 10 00 00    	add    $0x1000,%ebx
    kfree(p);
8010286f:	50                   	push   %eax
80102870:	e8 4b fe ff ff       	call   801026c0 <kfree>
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102875:	83 c4 10             	add    $0x10,%esp
80102878:	39 de                	cmp    %ebx,%esi
8010287a:	73 e4                	jae    80102860 <kinit1+0x40>
}
8010287c:	8d 65 f8             	lea    -0x8(%ebp),%esp
8010287f:	5b                   	pop    %ebx
80102880:	5e                   	pop    %esi
80102881:	5d                   	pop    %ebp
80102882:	c3                   	ret
80102883:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80102888:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010288f:	00 

80102890 <kalloc>:
char*
kalloc(void)
{
  struct run *r;

  if(kmem.use_lock)
80102890:	a1 94 16 11 80       	mov    0x80111694,%eax
80102895:	85 c0                	test   %eax,%eax
80102897:	75 1f                	jne    801028b8 <kalloc+0x28>
    acquire(&kmem.lock);
  r = kmem.freelist;
80102899:	a1 98 16 11 80       	mov    0x80111698,%eax
  if(r)
8010289e:	85 c0                	test   %eax,%eax
801028a0:	74 0e                	je     801028b0 <kalloc+0x20>
    kmem.freelist = r->next;
801028a2:	8b 10                	mov    (%eax),%edx
801028a4:	89 15 98 16 11 80    	mov    %edx,0x80111698
  if(kmem.use_lock)
801028aa:	c3                   	ret
801028ab:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    release(&kmem.lock);
  return (char*)r;
}
801028b0:	c3                   	ret
801028b1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
{
801028b8:	55                   	push   %ebp
801028b9:	89 e5                	mov    %esp,%ebp
801028bb:	83 ec 24             	sub    $0x24,%esp
    acquire(&kmem.lock);
801028be:	68 60 16 11 80       	push   $0x80111660
801028c3:	e8 18 20 00 00       	call   801048e0 <acquire>
  r = kmem.freelist;
801028c8:	a1 98 16 11 80       	mov    0x80111698,%eax
  if(kmem.use_lock)
801028cd:	8b 15 94 16 11 80    	mov    0x80111694,%edx
  if(r)
801028d3:	83 c4 10             	add    $0x10,%esp
801028d6:	85 c0                	test   %eax,%eax
801028d8:	74 08                	je     801028e2 <kalloc+0x52>
    kmem.freelist = r->next;
801028da:	8b 08                	mov    (%eax),%ecx
801028dc:	89 0d 98 16 11 80    	mov    %ecx,0x80111698
  if(kmem.use_lock)
801028e2:	85 d2                	test   %edx,%edx
801028e4:	74 16                	je     801028fc <kalloc+0x6c>
    release(&kmem.lock);
801028e6:	83 ec 0c             	sub    $0xc,%esp
801028e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
801028ec:	68 60 16 11 80       	push   $0x80111660
801028f1:	e8 8a 1f 00 00       	call   80104880 <release>
801028f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
801028f9:	83 c4 10             	add    $0x10,%esp
}
801028fc:	c9                   	leave
801028fd:	c3                   	ret
801028fe:	66 90                	xchg   %ax,%ax

80102900 <kbdgetc>:
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102900:	ba 64 00 00 00       	mov    $0x64,%edx
80102905:	ec                   	in     (%dx),%al
    normalmap, shiftmap, ctlmap, ctlmap
  };
  uint st, data, c;

  st = inb(KBSTATP);
  if((st & KBS_DIB) == 0)
80102906:	a8 01                	test   $0x1,%al
80102908:	0f 84 c2 00 00 00    	je     801029d0 <kbdgetc+0xd0>
{
8010290e:	55                   	push   %ebp
8010290f:	ba 60 00 00 00       	mov    $0x60,%edx
80102914:	89 e5                	mov    %esp,%ebp
80102916:	53                   	push   %ebx
80102917:	ec                   	in     (%dx),%al
    return -1;
  data = inb(KBDATAP);

  if(data == 0xE0){
    shift |= E0ESC;
80102918:	8b 1d 9c 16 11 80    	mov    0x8011169c,%ebx
  data = inb(KBDATAP);
8010291e:	0f b6 c8             	movzbl %al,%ecx
  if(data == 0xE0){
80102921:	3c e0                	cmp    $0xe0,%al
80102923:	74 53                	je     80102978 <kbdgetc+0x78>
    return 0;
  } else if(data & 0x80){
80102925:	84 c0                	test   %al,%al
80102927:	78 67                	js     80102990 <kbdgetc+0x90>
    // Key released
    data = (shift & E0ESC ? data : data & 0x7F);
    shift &= ~(shiftcode[data] | E0ESC);
    return 0;
  } else if(shift & E0ESC){
80102929:	f6 c3 40             	test   $0x40,%bl
8010292c:	74 09                	je     80102937 <kbdgetc+0x37>
    // Last character was an E0 escape; or with 0x80
    data |= 0x80;
8010292e:	83 c8 80             	or     $0xffffff80,%eax
    shift &= ~E0ESC;
80102931:	83 e3 bf             	and    $0xffffffbf,%ebx
    data |= 0x80;
80102934:	0f b6 c8             	movzbl %al,%ecx
  }

  shift |= shiftcode[data];
80102937:	0f b6 91 00 7d 10 80 	movzbl -0x7fef8300(%ecx),%edx
  shift ^= togglecode[data];
8010293e:	0f b6 81 00 7c 10 80 	movzbl -0x7fef8400(%ecx),%eax
  shift |= shiftcode[data];
80102945:	09 da                	or     %ebx,%edx
  shift ^= togglecode[data];
80102947:	31 c2                	xor    %eax,%edx
  c = charcode[shift & (CTL | SHIFT)][data];
80102949:	89 d0                	mov    %edx,%eax
  shift ^= togglecode[data];
8010294b:	89 15 9c 16 11 80    	mov    %edx,0x8011169c
  c = charcode[shift & (CTL | SHIFT)][data];
80102951:	83 e0 03             	and    $0x3,%eax
  if(shift & CAPSLOCK){
80102954:	83 e2 08             	and    $0x8,%edx
  c = charcode[shift & (CTL | SHIFT)][data];
80102957:	8b 04 85 e0 7b 10 80 	mov    -0x7fef8420(,%eax,4),%eax
8010295e:	0f b6 04 08          	movzbl (%eax,%ecx,1),%eax
  if(shift & CAPSLOCK){
80102962:	74 0b                	je     8010296f <kbdgetc+0x6f>
    if('a' <= c && c <= 'z')
80102964:	8d 50 9f             	lea    -0x61(%eax),%edx
80102967:	83 fa 19             	cmp    $0x19,%edx
8010296a:	77 4c                	ja     801029b8 <kbdgetc+0xb8>
      c += 'A' - 'a';
8010296c:	83 e8 20             	sub    $0x20,%eax
    else if('A' <= c && c <= 'Z')
      c += 'a' - 'A';
  }
  return c;
}
8010296f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102972:	c9                   	leave
80102973:	c3                   	ret
80102974:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    shift |= E0ESC;
80102978:	83 cb 40             	or     $0x40,%ebx
    return 0;
8010297b:	31 c0                	xor    %eax,%eax
    shift |= E0ESC;
8010297d:	89 1d 9c 16 11 80    	mov    %ebx,0x8011169c
}
80102983:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102986:	c9                   	leave
80102987:	c3                   	ret
80102988:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010298f:	00 
    data = (shift & E0ESC ? data : data & 0x7F);
80102990:	83 e0 7f             	and    $0x7f,%eax
80102993:	f6 c3 40             	test   $0x40,%bl
80102996:	0f 44 c8             	cmove  %eax,%ecx
    shift &= ~(shiftcode[data] | E0ESC);
80102999:	0f b6 81 00 7d 10 80 	movzbl -0x7fef8300(%ecx),%eax
801029a0:	83 c8 40             	or     $0x40,%eax
801029a3:	0f b6 c0             	movzbl %al,%eax
801029a6:	f7 d0                	not    %eax
801029a8:	21 d8                	and    %ebx,%eax
801029aa:	a3 9c 16 11 80       	mov    %eax,0x8011169c
    return 0;
801029af:	31 c0                	xor    %eax,%eax
801029b1:	eb d0                	jmp    80102983 <kbdgetc+0x83>
801029b3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    else if('A' <= c && c <= 'Z')
801029b8:	8d 48 bf             	lea    -0x41(%eax),%ecx
      c += 'a' - 'A';
801029bb:	8d 50 20             	lea    0x20(%eax),%edx
}
801029be:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801029c1:	c9                   	leave
      c += 'a' - 'A';
801029c2:	83 f9 1a             	cmp    $0x1a,%ecx
801029c5:	0f 42 c2             	cmovb  %edx,%eax
}
801029c8:	c3                   	ret
801029c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    return -1;
801029d0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
801029d5:	c3                   	ret
801029d6:	66 90                	xchg   %ax,%ax
801029d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801029df:	00 

801029e0 <kbdintr>:

void
kbdintr(void)
{
801029e0:	55                   	push   %ebp
801029e1:	89 e5                	mov    %esp,%ebp
801029e3:	83 ec 14             	sub    $0x14,%esp
  consoleintr(kbdgetc);
801029e6:	68 00 29 10 80       	push   $0x80102900
801029eb:	e8 e0 de ff ff       	call   801008d0 <consoleintr>
}
801029f0:	83 c4 10             	add    $0x10,%esp
801029f3:	c9                   	leave
801029f4:	c3                   	ret
801029f5:	66 90                	xchg   %ax,%ax
801029f7:	66 90                	xchg   %ax,%ax
801029f9:	66 90                	xchg   %ax,%ax
801029fb:	66 90                	xchg   %ax,%ax
801029fd:	66 90                	xchg   %ax,%ax
801029ff:	90                   	nop

80102a00 <lapicinit>:
}

void
lapicinit(void)
{
  if(!lapic)
80102a00:	a1 a0 16 11 80       	mov    0x801116a0,%eax
80102a05:	85 c0                	test   %eax,%eax
80102a07:	0f 84 cb 00 00 00    	je     80102ad8 <lapicinit+0xd8>
  lapic[index] = value;
80102a0d:	c7 80 f0 00 00 00 3f 	movl   $0x13f,0xf0(%eax)
80102a14:	01 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102a17:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102a1a:	c7 80 e0 03 00 00 0b 	movl   $0xb,0x3e0(%eax)
80102a21:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102a24:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102a27:	c7 80 20 03 00 00 20 	movl   $0x20020,0x320(%eax)
80102a2e:	00 02 00 
  lapic[ID];  // wait for write to finish, by reading
80102a31:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102a34:	c7 80 80 03 00 00 80 	movl   $0x989680,0x380(%eax)
80102a3b:	96 98 00 
  lapic[ID];  // wait for write to finish, by reading
80102a3e:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102a41:	c7 80 50 03 00 00 00 	movl   $0x10000,0x350(%eax)
80102a48:	00 01 00 
  lapic[ID];  // wait for write to finish, by reading
80102a4b:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102a4e:	c7 80 60 03 00 00 00 	movl   $0x10000,0x360(%eax)
80102a55:	00 01 00 
  lapic[ID];  // wait for write to finish, by reading
80102a58:	8b 50 20             	mov    0x20(%eax),%edx
  lapicw(LINT0, MASKED);
  lapicw(LINT1, MASKED);

  // Disable performance counter overflow interrupts
  // on machines that provide that interrupt entry.
  if(((lapic[VER]>>16) & 0xFF) >= 4)
80102a5b:	8b 50 30             	mov    0x30(%eax),%edx
80102a5e:	81 e2 00 00 fc 00    	and    $0xfc0000,%edx
80102a64:	75 7a                	jne    80102ae0 <lapicinit+0xe0>
  lapic[index] = value;
80102a66:	c7 80 70 03 00 00 33 	movl   $0x33,0x370(%eax)
80102a6d:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102a70:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102a73:	c7 80 80 02 00 00 00 	movl   $0x0,0x280(%eax)
80102a7a:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102a7d:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102a80:	c7 80 80 02 00 00 00 	movl   $0x0,0x280(%eax)
80102a87:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102a8a:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102a8d:	c7 80 b0 00 00 00 00 	movl   $0x0,0xb0(%eax)
80102a94:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102a97:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102a9a:	c7 80 10 03 00 00 00 	movl   $0x0,0x310(%eax)
80102aa1:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102aa4:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102aa7:	c7 80 00 03 00 00 00 	movl   $0x88500,0x300(%eax)
80102aae:	85 08 00 
  lapic[ID];  // wait for write to finish, by reading
80102ab1:	8b 50 20             	mov    0x20(%eax),%edx
  lapicw(EOI, 0);

  // Send an Init Level De-Assert to synchronise arbitration ID's.
  lapicw(ICRHI, 0);
  lapicw(ICRLO, BCAST | INIT | LEVEL);
  while(lapic[ICRLO] & DELIVS)
80102ab4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80102ab8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102abf:	00 
80102ac0:	8b 90 00 03 00 00    	mov    0x300(%eax),%edx
80102ac6:	80 e6 10             	and    $0x10,%dh
80102ac9:	75 f5                	jne    80102ac0 <lapicinit+0xc0>
  lapic[index] = value;
80102acb:	c7 80 80 00 00 00 00 	movl   $0x0,0x80(%eax)
80102ad2:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102ad5:	8b 40 20             	mov    0x20(%eax),%eax
    ;

  // Enable interrupts on the APIC (but not on the processor).
  lapicw(TPR, 0);
}
80102ad8:	c3                   	ret
80102ad9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  lapic[index] = value;
80102ae0:	c7 80 40 03 00 00 00 	movl   $0x10000,0x340(%eax)
80102ae7:	00 01 00 
  lapic[ID];  // wait for write to finish, by reading
80102aea:	8b 50 20             	mov    0x20(%eax),%edx
}
80102aed:	e9 74 ff ff ff       	jmp    80102a66 <lapicinit+0x66>
80102af2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80102af8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102aff:	00 

80102b00 <lapicid>:

int
lapicid(void)
{
  if (!lapic)
80102b00:	a1 a0 16 11 80       	mov    0x801116a0,%eax
80102b05:	85 c0                	test   %eax,%eax
80102b07:	74 07                	je     80102b10 <lapicid+0x10>
    return 0;
  return lapic[ID] >> 24;
80102b09:	8b 40 20             	mov    0x20(%eax),%eax
80102b0c:	c1 e8 18             	shr    $0x18,%eax
80102b0f:	c3                   	ret
80102b10:	31 c0                	xor    %eax,%eax
}
80102b12:	c3                   	ret
80102b13:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80102b18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102b1f:	00 

80102b20 <lapiceoi>:

// Acknowledge interrupt.
void
lapiceoi(void)
{
  if(lapic)
80102b20:	a1 a0 16 11 80       	mov    0x801116a0,%eax
80102b25:	85 c0                	test   %eax,%eax
80102b27:	74 0d                	je     80102b36 <lapiceoi+0x16>
  lapic[index] = value;
80102b29:	c7 80 b0 00 00 00 00 	movl   $0x0,0xb0(%eax)
80102b30:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102b33:	8b 40 20             	mov    0x20(%eax),%eax
    lapicw(EOI, 0);
}
80102b36:	c3                   	ret
80102b37:	90                   	nop
80102b38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102b3f:	00 

80102b40 <microdelay>:
// Spin for a given number of microseconds.
// On real hardware would want to tune this dynamically.
void
microdelay(int us)
{
}
80102b40:	c3                   	ret
80102b41:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80102b48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102b4f:	00 

80102b50 <lapicstartap>:

// Start additional processor running entry code at addr.
// See Appendix B of MultiProcessor Specification.
void
lapicstartap(uchar apicid, uint addr)
{
80102b50:	55                   	push   %ebp
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102b51:	b8 0f 00 00 00       	mov    $0xf,%eax
80102b56:	ba 70 00 00 00       	mov    $0x70,%edx
80102b5b:	89 e5                	mov    %esp,%ebp
80102b5d:	56                   	push   %esi
80102b5e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80102b61:	53                   	push   %ebx
80102b62:	8b 5d 08             	mov    0x8(%ebp),%ebx
80102b65:	ee                   	out    %al,(%dx)
80102b66:	b8 0a 00 00 00       	mov    $0xa,%eax
80102b6b:	ba 71 00 00 00       	mov    $0x71,%edx
80102b70:	ee                   	out    %al,(%dx)
  // and the warm reset vector (DWORD based at 40:67) to point at
  // the AP startup code prior to the [universal startup algorithm]."
  outb(CMOS_PORT, 0xF);  // offset 0xF is shutdown code
  outb(CMOS_PORT+1, 0x0A);
  wrv = (ushort*)P2V((0x40<<4 | 0x67));  // Warm reset vector
  wrv[0] = 0;
80102b71:	31 c0                	xor    %eax,%eax
  lapic[index] = value;
80102b73:	c1 e3 18             	shl    $0x18,%ebx
  wrv[0] = 0;
80102b76:	66 a3 67 04 00 80    	mov    %ax,0x80000467
  wrv[1] = addr >> 4;
80102b7c:	89 c8                	mov    %ecx,%eax
  // when it is in the halted state due to an INIT.  So the second
  // should be ignored, but it is part of the official Intel algorithm.
  // Bochs complains about the second one.  Too bad for Bochs.
  for(i = 0; i < 2; i++){
    lapicw(ICRHI, apicid<<24);
    lapicw(ICRLO, STARTUP | (addr>>12));
80102b7e:	c1 e9 0c             	shr    $0xc,%ecx
  wrv[1] = addr >> 4;
80102b81:	c1 e8 04             	shr    $0x4,%eax
    lapicw(ICRLO, STARTUP | (addr>>12));
80102b84:	80 cd 06             	or     $0x6,%ch
  wrv[1] = addr >> 4;
80102b87:	66 a3 69 04 00 80    	mov    %ax,0x80000469
  lapic[index] = value;
80102b8d:	a1 a0 16 11 80       	mov    0x801116a0,%eax
80102b92:	89 98 10 03 00 00    	mov    %ebx,0x310(%eax)
  lapic[ID];  // wait for write to finish, by reading
80102b98:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102b9b:	c7 80 00 03 00 00 00 	movl   $0xc500,0x300(%eax)
80102ba2:	c5 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102ba5:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102ba8:	c7 80 00 03 00 00 00 	movl   $0x8500,0x300(%eax)
80102baf:	85 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102bb2:	8b 50 20             	mov    0x20(%eax),%edx
    lapicw(ICRLO, STARTUP | (addr>>12));
80102bb5:	ba 02 00 00 00       	mov    $0x2,%edx
  lapic[index] = value;
80102bba:	89 98 10 03 00 00    	mov    %ebx,0x310(%eax)
  lapic[ID];  // wait for write to finish, by reading
80102bc0:	8b 70 20             	mov    0x20(%eax),%esi
  lapic[index] = value;
80102bc3:	89 88 00 03 00 00    	mov    %ecx,0x300(%eax)
  lapic[ID];  // wait for write to finish, by reading
80102bc9:	8b 70 20             	mov    0x20(%eax),%esi
  for(i = 0; i < 2; i++){
80102bcc:	83 fa 01             	cmp    $0x1,%edx
80102bcf:	75 07                	jne    80102bd8 <lapicstartap+0x88>
    microdelay(200);
  }
}
80102bd1:	5b                   	pop    %ebx
80102bd2:	5e                   	pop    %esi
80102bd3:	5d                   	pop    %ebp
80102bd4:	c3                   	ret
80102bd5:	8d 76 00             	lea    0x0(%esi),%esi
80102bd8:	ba 01 00 00 00       	mov    $0x1,%edx
80102bdd:	eb db                	jmp    80102bba <lapicstartap+0x6a>
80102bdf:	90                   	nop

80102be0 <cmostime>:
}

// qemu seems to use 24-hour GWT and the values are BCD encoded
void
cmostime(struct rtcdate *r)
{
80102be0:	55                   	push   %ebp
80102be1:	b8 0b 00 00 00       	mov    $0xb,%eax
80102be6:	ba 70 00 00 00       	mov    $0x70,%edx
80102beb:	89 e5                	mov    %esp,%ebp
80102bed:	57                   	push   %edi
80102bee:	56                   	push   %esi
80102bef:	53                   	push   %ebx
80102bf0:	83 ec 4c             	sub    $0x4c,%esp
80102bf3:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102bf4:	ba 71 00 00 00       	mov    $0x71,%edx
80102bf9:	ec                   	in     (%dx),%al
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102bfa:	88 45 b4             	mov    %al,-0x4c(%ebp)
80102bfd:	8d 76 00             	lea    0x0(%esi),%esi
80102c00:	31 c0                	xor    %eax,%eax
80102c02:	ba 70 00 00 00       	mov    $0x70,%edx
80102c07:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102c08:	ba 71 00 00 00       	mov    $0x71,%edx
80102c0d:	ec                   	in     (%dx),%al
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102c0e:	ba 70 00 00 00       	mov    $0x70,%edx
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102c13:	88 45 b7             	mov    %al,-0x49(%ebp)
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102c16:	b8 02 00 00 00       	mov    $0x2,%eax
80102c1b:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102c1c:	ba 71 00 00 00       	mov    $0x71,%edx
80102c21:	ec                   	in     (%dx),%al
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102c22:	ba 70 00 00 00       	mov    $0x70,%edx
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102c27:	88 45 b6             	mov    %al,-0x4a(%ebp)
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102c2a:	b8 04 00 00 00       	mov    $0x4,%eax
80102c2f:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102c30:	ba 71 00 00 00       	mov    $0x71,%edx
80102c35:	ec                   	in     (%dx),%al
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102c36:	ba 70 00 00 00       	mov    $0x70,%edx
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102c3b:	88 45 b5             	mov    %al,-0x4b(%ebp)
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102c3e:	b8 07 00 00 00       	mov    $0x7,%eax
80102c43:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102c44:	ba 71 00 00 00       	mov    $0x71,%edx
80102c49:	ec                   	in     (%dx),%al
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102c4a:	ba 70 00 00 00       	mov    $0x70,%edx
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102c4f:	89 c7                	mov    %eax,%edi
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102c51:	b8 08 00 00 00       	mov    $0x8,%eax
80102c56:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102c57:	ba 71 00 00 00       	mov    $0x71,%edx
80102c5c:	ec                   	in     (%dx),%al
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102c5d:	ba 70 00 00 00       	mov    $0x70,%edx
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102c62:	89 c6                	mov    %eax,%esi
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102c64:	b8 09 00 00 00       	mov    $0x9,%eax
80102c69:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102c6a:	ba 71 00 00 00       	mov    $0x71,%edx
80102c6f:	ec                   	in     (%dx),%al
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102c70:	ba 70 00 00 00       	mov    $0x70,%edx
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102c75:	0f b6 d8             	movzbl %al,%ebx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102c78:	b8 0a 00 00 00       	mov    $0xa,%eax
80102c7d:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102c7e:	ba 71 00 00 00       	mov    $0x71,%edx
80102c83:	ec                   	in     (%dx),%al
  bcd = (sb & (1 << 2)) == 0;

  // make sure CMOS doesn't modify time while we read it
  for(;;) {
    fill_rtcdate(&t1);
    if(cmos_read(CMOS_STATA) & CMOS_UIP)
80102c84:	84 c0                	test   %al,%al
80102c86:	0f 88 74 ff ff ff    	js     80102c00 <cmostime+0x20>
  return inb(CMOS_RETURN);
80102c8c:	0f b6 45 b7          	movzbl -0x49(%ebp),%eax
80102c90:	89 fa                	mov    %edi,%edx
80102c92:	89 5d cc             	mov    %ebx,-0x34(%ebp)
80102c95:	0f b6 fa             	movzbl %dl,%edi
80102c98:	89 f2                	mov    %esi,%edx
80102c9a:	89 45 b8             	mov    %eax,-0x48(%ebp)
80102c9d:	0f b6 45 b6          	movzbl -0x4a(%ebp),%eax
80102ca1:	0f b6 f2             	movzbl %dl,%esi
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102ca4:	ba 70 00 00 00       	mov    $0x70,%edx
80102ca9:	89 7d c4             	mov    %edi,-0x3c(%ebp)
80102cac:	89 45 bc             	mov    %eax,-0x44(%ebp)
80102caf:	0f b6 45 b5          	movzbl -0x4b(%ebp),%eax
80102cb3:	89 75 c8             	mov    %esi,-0x38(%ebp)
80102cb6:	89 45 c0             	mov    %eax,-0x40(%ebp)
80102cb9:	31 c0                	xor    %eax,%eax
80102cbb:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102cbc:	ba 71 00 00 00       	mov    $0x71,%edx
80102cc1:	ec                   	in     (%dx),%al
80102cc2:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102cc5:	ba 70 00 00 00       	mov    $0x70,%edx
80102cca:	89 45 d0             	mov    %eax,-0x30(%ebp)
80102ccd:	b8 02 00 00 00       	mov    $0x2,%eax
80102cd2:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102cd3:	ba 71 00 00 00       	mov    $0x71,%edx
80102cd8:	ec                   	in     (%dx),%al
80102cd9:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102cdc:	ba 70 00 00 00       	mov    $0x70,%edx
80102ce1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
80102ce4:	b8 04 00 00 00       	mov    $0x4,%eax
80102ce9:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102cea:	ba 71 00 00 00       	mov    $0x71,%edx
80102cef:	ec                   	in     (%dx),%al
80102cf0:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102cf3:	ba 70 00 00 00       	mov    $0x70,%edx
80102cf8:	89 45 d8             	mov    %eax,-0x28(%ebp)
80102cfb:	b8 07 00 00 00       	mov    $0x7,%eax
80102d00:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102d01:	ba 71 00 00 00       	mov    $0x71,%edx
80102d06:	ec                   	in     (%dx),%al
80102d07:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102d0a:	ba 70 00 00 00       	mov    $0x70,%edx
80102d0f:	89 45 dc             	mov    %eax,-0x24(%ebp)
80102d12:	b8 08 00 00 00       	mov    $0x8,%eax
80102d17:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102d18:	ba 71 00 00 00       	mov    $0x71,%edx
80102d1d:	ec                   	in     (%dx),%al
80102d1e:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102d21:	ba 70 00 00 00       	mov    $0x70,%edx
80102d26:	89 45 e0             	mov    %eax,-0x20(%ebp)
80102d29:	b8 09 00 00 00       	mov    $0x9,%eax
80102d2e:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102d2f:	ba 71 00 00 00       	mov    $0x71,%edx
80102d34:	ec                   	in     (%dx),%al
80102d35:	0f b6 c0             	movzbl %al,%eax
        continue;
    fill_rtcdate(&t2);
    if(memcmp(&t1, &t2, sizeof(t1)) == 0)
80102d38:	83 ec 04             	sub    $0x4,%esp
  return inb(CMOS_RETURN);
80102d3b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
    if(memcmp(&t1, &t2, sizeof(t1)) == 0)
80102d3e:	8d 45 d0             	lea    -0x30(%ebp),%eax
80102d41:	6a 18                	push   $0x18
80102d43:	50                   	push   %eax
80102d44:	8d 45 b8             	lea    -0x48(%ebp),%eax
80102d47:	50                   	push   %eax
80102d48:	e8 f3 1c 00 00       	call   80104a40 <memcmp>
80102d4d:	83 c4 10             	add    $0x10,%esp
80102d50:	85 c0                	test   %eax,%eax
80102d52:	0f 85 a8 fe ff ff    	jne    80102c00 <cmostime+0x20>
      break;
  }

  // convert
  if(bcd) {
80102d58:	8b 5d 08             	mov    0x8(%ebp),%ebx
80102d5b:	f6 45 b4 04          	testb  $0x4,-0x4c(%ebp)
80102d5f:	75 78                	jne    80102dd9 <cmostime+0x1f9>
#define    CONV(x)     (t1.x = ((t1.x >> 4) * 10) + (t1.x & 0xf))
    CONV(second);
80102d61:	8b 45 b8             	mov    -0x48(%ebp),%eax
80102d64:	89 c2                	mov    %eax,%edx
80102d66:	83 e0 0f             	and    $0xf,%eax
80102d69:	c1 ea 04             	shr    $0x4,%edx
80102d6c:	8d 14 92             	lea    (%edx,%edx,4),%edx
80102d6f:	8d 04 50             	lea    (%eax,%edx,2),%eax
80102d72:	89 45 b8             	mov    %eax,-0x48(%ebp)
    CONV(minute);
80102d75:	8b 45 bc             	mov    -0x44(%ebp),%eax
80102d78:	89 c2                	mov    %eax,%edx
80102d7a:	83 e0 0f             	and    $0xf,%eax
80102d7d:	c1 ea 04             	shr    $0x4,%edx
80102d80:	8d 14 92             	lea    (%edx,%edx,4),%edx
80102d83:	8d 04 50             	lea    (%eax,%edx,2),%eax
80102d86:	89 45 bc             	mov    %eax,-0x44(%ebp)
    CONV(hour  );
80102d89:	8b 45 c0             	mov    -0x40(%ebp),%eax
80102d8c:	89 c2                	mov    %eax,%edx
80102d8e:	83 e0 0f             	and    $0xf,%eax
80102d91:	c1 ea 04             	shr    $0x4,%edx
80102d94:	8d 14 92             	lea    (%edx,%edx,4),%edx
80102d97:	8d 04 50             	lea    (%eax,%edx,2),%eax
80102d9a:	89 45 c0             	mov    %eax,-0x40(%ebp)
    CONV(day   );
80102d9d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
80102da0:	89 c2                	mov    %eax,%edx
80102da2:	83 e0 0f             	and    $0xf,%eax
80102da5:	c1 ea 04             	shr    $0x4,%edx
80102da8:	8d 14 92             	lea    (%edx,%edx,4),%edx
80102dab:	8d 04 50             	lea    (%eax,%edx,2),%eax
80102dae:	89 45 c4             	mov    %eax,-0x3c(%ebp)
    CONV(month );
80102db1:	8b 45 c8             	mov    -0x38(%ebp),%eax
80102db4:	89 c2                	mov    %eax,%edx
80102db6:	83 e0 0f             	and    $0xf,%eax
80102db9:	c1 ea 04             	shr    $0x4,%edx
80102dbc:	8d 14 92             	lea    (%edx,%edx,4),%edx
80102dbf:	8d 04 50             	lea    (%eax,%edx,2),%eax
80102dc2:	89 45 c8             	mov    %eax,-0x38(%ebp)
    CONV(year  );
80102dc5:	8b 45 cc             	mov    -0x34(%ebp),%eax
80102dc8:	89 c2                	mov    %eax,%edx
80102dca:	83 e0 0f             	and    $0xf,%eax
80102dcd:	c1 ea 04             	shr    $0x4,%edx
80102dd0:	8d 14 92             	lea    (%edx,%edx,4),%edx
80102dd3:	8d 04 50             	lea    (%eax,%edx,2),%eax
80102dd6:	89 45 cc             	mov    %eax,-0x34(%ebp)
#undef     CONV
  }

  *r = t1;
80102dd9:	8b 45 b8             	mov    -0x48(%ebp),%eax
80102ddc:	89 03                	mov    %eax,(%ebx)
80102dde:	8b 45 bc             	mov    -0x44(%ebp),%eax
80102de1:	89 43 04             	mov    %eax,0x4(%ebx)
80102de4:	8b 45 c0             	mov    -0x40(%ebp),%eax
80102de7:	89 43 08             	mov    %eax,0x8(%ebx)
80102dea:	8b 45 c4             	mov    -0x3c(%ebp),%eax
80102ded:	89 43 0c             	mov    %eax,0xc(%ebx)
80102df0:	8b 45 c8             	mov    -0x38(%ebp),%eax
80102df3:	89 43 10             	mov    %eax,0x10(%ebx)
80102df6:	8b 45 cc             	mov    -0x34(%ebp),%eax
80102df9:	89 43 14             	mov    %eax,0x14(%ebx)
  r->year += 2000;
80102dfc:	81 43 14 d0 07 00 00 	addl   $0x7d0,0x14(%ebx)
}
80102e03:	8d 65 f4             	lea    -0xc(%ebp),%esp
80102e06:	5b                   	pop    %ebx
80102e07:	5e                   	pop    %esi
80102e08:	5f                   	pop    %edi
80102e09:	5d                   	pop    %ebp
80102e0a:	c3                   	ret
80102e0b:	66 90                	xchg   %ax,%ax
80102e0d:	66 90                	xchg   %ax,%ax
80102e0f:	66 90                	xchg   %ax,%ax
80102e11:	66 90                	xchg   %ax,%ax
80102e13:	66 90                	xchg   %ax,%ax
80102e15:	66 90                	xchg   %ax,%ax
80102e17:	66 90                	xchg   %ax,%ax
80102e19:	66 90                	xchg   %ax,%ax
80102e1b:	66 90                	xchg   %ax,%ax
80102e1d:	66 90                	xchg   %ax,%ax
80102e1f:	90                   	nop

80102e20 <install_trans>:
static void
install_trans(void)
{
  int tail;

  for (tail = 0; tail < log.lh.n; tail++) {
80102e20:	8b 0d 08 17 11 80    	mov    0x80111708,%ecx
80102e26:	85 c9                	test   %ecx,%ecx
80102e28:	0f 8e 8a 00 00 00    	jle    80102eb8 <install_trans+0x98>
{
80102e2e:	55                   	push   %ebp
80102e2f:	89 e5                	mov    %esp,%ebp
80102e31:	57                   	push   %edi
  for (tail = 0; tail < log.lh.n; tail++) {
80102e32:	31 ff                	xor    %edi,%edi
{
80102e34:	56                   	push   %esi
80102e35:	53                   	push   %ebx
80102e36:	83 ec 0c             	sub    $0xc,%esp
80102e39:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    struct buf *lbuf = bread(log.dev, log.start+tail+1); // read log block
80102e40:	a1 f4 16 11 80       	mov    0x801116f4,%eax
80102e45:	83 ec 08             	sub    $0x8,%esp
80102e48:	8d 44 38 01          	lea    0x1(%eax,%edi,1),%eax
80102e4c:	50                   	push   %eax
80102e4d:	ff 35 04 17 11 80    	push   0x80111704
80102e53:	e8 78 d2 ff ff       	call   801000d0 <bread>
80102e58:	89 c6                	mov    %eax,%esi
    struct buf *dbuf = bread(log.dev, log.lh.block[tail]); // read dst
80102e5a:	58                   	pop    %eax
80102e5b:	5a                   	pop    %edx
80102e5c:	ff 34 bd 0c 17 11 80 	push   -0x7feee8f4(,%edi,4)
80102e63:	ff 35 04 17 11 80    	push   0x80111704
  for (tail = 0; tail < log.lh.n; tail++) {
80102e69:	83 c7 01             	add    $0x1,%edi
    struct buf *dbuf = bread(log.dev, log.lh.block[tail]); // read dst
80102e6c:	e8 5f d2 ff ff       	call   801000d0 <bread>
    memmove(dbuf->data, lbuf->data, BSIZE);  // copy block to dst
80102e71:	83 c4 0c             	add    $0xc,%esp
    struct buf *dbuf = bread(log.dev, log.lh.block[tail]); // read dst
80102e74:	89 c3                	mov    %eax,%ebx
    memmove(dbuf->data, lbuf->data, BSIZE);  // copy block to dst
80102e76:	8d 46 5c             	lea    0x5c(%esi),%eax
80102e79:	68 00 02 00 00       	push   $0x200
80102e7e:	50                   	push   %eax
80102e7f:	8d 43 5c             	lea    0x5c(%ebx),%eax
80102e82:	50                   	push   %eax
80102e83:	e8 08 1c 00 00       	call   80104a90 <memmove>
    bwrite(dbuf);  // write dst to disk
80102e88:	89 1c 24             	mov    %ebx,(%esp)
80102e8b:	e8 30 d3 ff ff       	call   801001c0 <bwrite>
    brelse(lbuf);
80102e90:	89 34 24             	mov    %esi,(%esp)
80102e93:	e8 68 d3 ff ff       	call   80100200 <brelse>
    brelse(dbuf);
80102e98:	89 1c 24             	mov    %ebx,(%esp)
80102e9b:	e8 60 d3 ff ff       	call   80100200 <brelse>
  for (tail = 0; tail < log.lh.n; tail++) {
80102ea0:	83 c4 10             	add    $0x10,%esp
80102ea3:	39 3d 08 17 11 80    	cmp    %edi,0x80111708
80102ea9:	7f 95                	jg     80102e40 <install_trans+0x20>
  }
}
80102eab:	8d 65 f4             	lea    -0xc(%ebp),%esp
80102eae:	5b                   	pop    %ebx
80102eaf:	5e                   	pop    %esi
80102eb0:	5f                   	pop    %edi
80102eb1:	5d                   	pop    %ebp
80102eb2:	c3                   	ret
80102eb3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80102eb8:	c3                   	ret
80102eb9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80102ec0 <write_head>:
// Write in-memory log header to disk.
// This is the true point at which the
// current transaction commits.
static void
write_head(void)
{
80102ec0:	55                   	push   %ebp
80102ec1:	89 e5                	mov    %esp,%ebp
80102ec3:	53                   	push   %ebx
80102ec4:	83 ec 0c             	sub    $0xc,%esp
  struct buf *buf = bread(log.dev, log.start);
80102ec7:	ff 35 f4 16 11 80    	push   0x801116f4
80102ecd:	ff 35 04 17 11 80    	push   0x80111704
80102ed3:	e8 f8 d1 ff ff       	call   801000d0 <bread>
  struct logheader *hb = (struct logheader *) (buf->data);
  int i;
  hb->n = log.lh.n;
  for (i = 0; i < log.lh.n; i++) {
80102ed8:	83 c4 10             	add    $0x10,%esp
  struct buf *buf = bread(log.dev, log.start);
80102edb:	89 c3                	mov    %eax,%ebx
  hb->n = log.lh.n;
80102edd:	a1 08 17 11 80       	mov    0x80111708,%eax
80102ee2:	89 43 5c             	mov    %eax,0x5c(%ebx)
  for (i = 0; i < log.lh.n; i++) {
80102ee5:	85 c0                	test   %eax,%eax
80102ee7:	7e 29                	jle    80102f12 <write_head+0x52>
80102ee9:	31 d2                	xor    %edx,%edx
80102eeb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80102ef0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102ef7:	00 
80102ef8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102eff:	00 
    hb->block[i] = log.lh.block[i];
80102f00:	8b 0c 95 0c 17 11 80 	mov    -0x7feee8f4(,%edx,4),%ecx
80102f07:	89 4c 93 60          	mov    %ecx,0x60(%ebx,%edx,4)
  for (i = 0; i < log.lh.n; i++) {
80102f0b:	83 c2 01             	add    $0x1,%edx
80102f0e:	39 d0                	cmp    %edx,%eax
80102f10:	75 ee                	jne    80102f00 <write_head+0x40>
  }
  bwrite(buf);
80102f12:	83 ec 0c             	sub    $0xc,%esp
80102f15:	53                   	push   %ebx
80102f16:	e8 a5 d2 ff ff       	call   801001c0 <bwrite>
  brelse(buf);
80102f1b:	89 1c 24             	mov    %ebx,(%esp)
80102f1e:	e8 dd d2 ff ff       	call   80100200 <brelse>
}
80102f23:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102f26:	83 c4 10             	add    $0x10,%esp
80102f29:	c9                   	leave
80102f2a:	c3                   	ret
80102f2b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80102f30 <initlog>:
{
80102f30:	55                   	push   %ebp
80102f31:	89 e5                	mov    %esp,%ebp
80102f33:	53                   	push   %ebx
80102f34:	83 ec 3c             	sub    $0x3c,%esp
80102f37:	8b 5d 08             	mov    0x8(%ebp),%ebx
  initlock(&log.lock, "log");
80102f3a:	68 1b 77 10 80       	push   $0x8010771b
80102f3f:	68 c0 16 11 80       	push   $0x801116c0
80102f44:	e8 77 17 00 00       	call   801046c0 <initlock>
  readsb(dev, &sb);
80102f49:	58                   	pop    %eax
80102f4a:	8d 45 cc             	lea    -0x34(%ebp),%eax
80102f4d:	5a                   	pop    %edx
80102f4e:	50                   	push   %eax
80102f4f:	53                   	push   %ebx
80102f50:	e8 4b e7 ff ff       	call   801016a0 <readsb>
  log.start = sb.logstart;
80102f55:	8b 45 e0             	mov    -0x20(%ebp),%eax
  struct buf *buf = bread(log.dev, log.start);
80102f58:	59                   	pop    %ecx
  log.dev = dev;
80102f59:	89 1d 04 17 11 80    	mov    %ebx,0x80111704
  log.size = sb.nlog;
80102f5f:	8b 55 dc             	mov    -0x24(%ebp),%edx
  log.start = sb.logstart;
80102f62:	a3 f4 16 11 80       	mov    %eax,0x801116f4
  log.size = sb.nlog;
80102f67:	89 15 f8 16 11 80    	mov    %edx,0x801116f8
  struct buf *buf = bread(log.dev, log.start);
80102f6d:	5a                   	pop    %edx
80102f6e:	50                   	push   %eax
80102f6f:	53                   	push   %ebx
80102f70:	e8 5b d1 ff ff       	call   801000d0 <bread>
  for (i = 0; i < log.lh.n; i++) {
80102f75:	83 c4 10             	add    $0x10,%esp
  log.lh.n = lh->n;
80102f78:	8b 58 5c             	mov    0x5c(%eax),%ebx
80102f7b:	89 1d 08 17 11 80    	mov    %ebx,0x80111708
  for (i = 0; i < log.lh.n; i++) {
80102f81:	85 db                	test   %ebx,%ebx
80102f83:	7e 2d                	jle    80102fb2 <initlog+0x82>
80102f85:	31 d2                	xor    %edx,%edx
80102f87:	eb 17                	jmp    80102fa0 <initlog+0x70>
80102f89:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80102f90:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102f97:	00 
80102f98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102f9f:	00 
    log.lh.block[i] = lh->block[i];
80102fa0:	8b 4c 90 60          	mov    0x60(%eax,%edx,4),%ecx
80102fa4:	89 0c 95 0c 17 11 80 	mov    %ecx,-0x7feee8f4(,%edx,4)
  for (i = 0; i < log.lh.n; i++) {
80102fab:	83 c2 01             	add    $0x1,%edx
80102fae:	39 d3                	cmp    %edx,%ebx
80102fb0:	75 ee                	jne    80102fa0 <initlog+0x70>
  brelse(buf);
80102fb2:	83 ec 0c             	sub    $0xc,%esp
80102fb5:	50                   	push   %eax
80102fb6:	e8 45 d2 ff ff       	call   80100200 <brelse>

static void
recover_from_log(void)
{
  read_head();
  install_trans(); // if committed, copy from log to disk
80102fbb:	e8 60 fe ff ff       	call   80102e20 <install_trans>
  log.lh.n = 0;
80102fc0:	c7 05 08 17 11 80 00 	movl   $0x0,0x80111708
80102fc7:	00 00 00 
  write_head(); // clear the log
80102fca:	e8 f1 fe ff ff       	call   80102ec0 <write_head>
}
80102fcf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102fd2:	83 c4 10             	add    $0x10,%esp
80102fd5:	c9                   	leave
80102fd6:	c3                   	ret
80102fd7:	90                   	nop
80102fd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102fdf:	00 

80102fe0 <begin_op>:
}

// called at the start of each FS system call.
void
begin_op(void)
{
80102fe0:	55                   	push   %ebp
80102fe1:	89 e5                	mov    %esp,%ebp
80102fe3:	83 ec 14             	sub    $0x14,%esp
  acquire(&log.lock);
80102fe6:	68 c0 16 11 80       	push   $0x801116c0
80102feb:	e8 f0 18 00 00       	call   801048e0 <acquire>
80102ff0:	83 c4 10             	add    $0x10,%esp
80102ff3:	eb 18                	jmp    8010300d <begin_op+0x2d>
80102ff5:	8d 76 00             	lea    0x0(%esi),%esi
  while(1){
    if(log.committing){
      sleep(&log, &log.lock);
80102ff8:	83 ec 08             	sub    $0x8,%esp
80102ffb:	68 c0 16 11 80       	push   $0x801116c0
80103000:	68 c0 16 11 80       	push   $0x801116c0
80103005:	e8 06 13 00 00       	call   80104310 <sleep>
8010300a:	83 c4 10             	add    $0x10,%esp
    if(log.committing){
8010300d:	a1 00 17 11 80       	mov    0x80111700,%eax
80103012:	85 c0                	test   %eax,%eax
80103014:	75 e2                	jne    80102ff8 <begin_op+0x18>
    } else if(log.lh.n + (log.outstanding+1)*MAXOPBLOCKS > LOGSIZE){
80103016:	a1 fc 16 11 80       	mov    0x801116fc,%eax
8010301b:	8b 15 08 17 11 80    	mov    0x80111708,%edx
80103021:	83 c0 01             	add    $0x1,%eax
80103024:	8d 0c 80             	lea    (%eax,%eax,4),%ecx
80103027:	8d 14 4a             	lea    (%edx,%ecx,2),%edx
8010302a:	83 fa 1e             	cmp    $0x1e,%edx
8010302d:	7f c9                	jg     80102ff8 <begin_op+0x18>
      // this op might exhaust log space; wait for commit.
      sleep(&log, &log.lock);
    } else {
      log.outstanding += 1;
      release(&log.lock);
8010302f:	83 ec 0c             	sub    $0xc,%esp
      log.outstanding += 1;
80103032:	a3 fc 16 11 80       	mov    %eax,0x801116fc
      release(&log.lock);
80103037:	68 c0 16 11 80       	push   $0x801116c0
8010303c:	e8 3f 18 00 00       	call   80104880 <release>
      break;
    }
  }
}
80103041:	83 c4 10             	add    $0x10,%esp
80103044:	c9                   	leave
80103045:	c3                   	ret
80103046:	66 90                	xchg   %ax,%ax
80103048:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010304f:	00 

80103050 <end_op>:

// called at the end of each FS system call.
// commits if this was the last outstanding operation.
void
end_op(void)
{
80103050:	55                   	push   %ebp
80103051:	89 e5                	mov    %esp,%ebp
80103053:	57                   	push   %edi
80103054:	56                   	push   %esi
80103055:	53                   	push   %ebx
80103056:	83 ec 18             	sub    $0x18,%esp
  int do_commit = 0;

  acquire(&log.lock);
80103059:	68 c0 16 11 80       	push   $0x801116c0
8010305e:	e8 7d 18 00 00       	call   801048e0 <acquire>
  log.outstanding -= 1;
80103063:	a1 fc 16 11 80       	mov    0x801116fc,%eax
  if(log.committing)
80103068:	8b 35 00 17 11 80    	mov    0x80111700,%esi
8010306e:	83 c4 10             	add    $0x10,%esp
  log.outstanding -= 1;
80103071:	8d 58 ff             	lea    -0x1(%eax),%ebx
80103074:	89 1d fc 16 11 80    	mov    %ebx,0x801116fc
  if(log.committing)
8010307a:	85 f6                	test   %esi,%esi
8010307c:	0f 85 22 01 00 00    	jne    801031a4 <end_op+0x154>
    panic("log.committing");
  if(log.outstanding == 0){
80103082:	85 db                	test   %ebx,%ebx
80103084:	0f 85 f6 00 00 00    	jne    80103180 <end_op+0x130>
    do_commit = 1;
    log.committing = 1;
8010308a:	c7 05 00 17 11 80 01 	movl   $0x1,0x80111700
80103091:	00 00 00 
    // begin_op() may be waiting for log space,
    // and decrementing log.outstanding has decreased
    // the amount of reserved space.
    wakeup(&log);
  }
  release(&log.lock);
80103094:	83 ec 0c             	sub    $0xc,%esp
80103097:	68 c0 16 11 80       	push   $0x801116c0
8010309c:	e8 df 17 00 00       	call   80104880 <release>
}

static void
commit()
{
  if (log.lh.n > 0) {
801030a1:	8b 0d 08 17 11 80    	mov    0x80111708,%ecx
801030a7:	83 c4 10             	add    $0x10,%esp
801030aa:	85 c9                	test   %ecx,%ecx
801030ac:	7f 42                	jg     801030f0 <end_op+0xa0>
    acquire(&log.lock);
801030ae:	83 ec 0c             	sub    $0xc,%esp
801030b1:	68 c0 16 11 80       	push   $0x801116c0
801030b6:	e8 25 18 00 00       	call   801048e0 <acquire>
    log.committing = 0;
801030bb:	c7 05 00 17 11 80 00 	movl   $0x0,0x80111700
801030c2:	00 00 00 
    wakeup(&log);
801030c5:	c7 04 24 c0 16 11 80 	movl   $0x801116c0,(%esp)
801030cc:	e8 ff 12 00 00       	call   801043d0 <wakeup>
    release(&log.lock);
801030d1:	c7 04 24 c0 16 11 80 	movl   $0x801116c0,(%esp)
801030d8:	e8 a3 17 00 00       	call   80104880 <release>
801030dd:	83 c4 10             	add    $0x10,%esp
}
801030e0:	8d 65 f4             	lea    -0xc(%ebp),%esp
801030e3:	5b                   	pop    %ebx
801030e4:	5e                   	pop    %esi
801030e5:	5f                   	pop    %edi
801030e6:	5d                   	pop    %ebp
801030e7:	c3                   	ret
801030e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801030ef:	00 
    struct buf *to = bread(log.dev, log.start+tail+1); // log block
801030f0:	a1 f4 16 11 80       	mov    0x801116f4,%eax
801030f5:	83 ec 08             	sub    $0x8,%esp
801030f8:	8d 44 18 01          	lea    0x1(%eax,%ebx,1),%eax
801030fc:	50                   	push   %eax
801030fd:	ff 35 04 17 11 80    	push   0x80111704
80103103:	e8 c8 cf ff ff       	call   801000d0 <bread>
80103108:	89 c6                	mov    %eax,%esi
    struct buf *from = bread(log.dev, log.lh.block[tail]); // cache block
8010310a:	58                   	pop    %eax
8010310b:	5a                   	pop    %edx
8010310c:	ff 34 9d 0c 17 11 80 	push   -0x7feee8f4(,%ebx,4)
80103113:	ff 35 04 17 11 80    	push   0x80111704
  for (tail = 0; tail < log.lh.n; tail++) {
80103119:	83 c3 01             	add    $0x1,%ebx
    struct buf *from = bread(log.dev, log.lh.block[tail]); // cache block
8010311c:	e8 af cf ff ff       	call   801000d0 <bread>
    memmove(to->data, from->data, BSIZE);
80103121:	83 c4 0c             	add    $0xc,%esp
    struct buf *from = bread(log.dev, log.lh.block[tail]); // cache block
80103124:	89 c7                	mov    %eax,%edi
    memmove(to->data, from->data, BSIZE);
80103126:	8d 40 5c             	lea    0x5c(%eax),%eax
80103129:	68 00 02 00 00       	push   $0x200
8010312e:	50                   	push   %eax
8010312f:	8d 46 5c             	lea    0x5c(%esi),%eax
80103132:	50                   	push   %eax
80103133:	e8 58 19 00 00       	call   80104a90 <memmove>
    bwrite(to);  // write the log
80103138:	89 34 24             	mov    %esi,(%esp)
8010313b:	e8 80 d0 ff ff       	call   801001c0 <bwrite>
    brelse(from);
80103140:	89 3c 24             	mov    %edi,(%esp)
80103143:	e8 b8 d0 ff ff       	call   80100200 <brelse>
    brelse(to);
80103148:	89 34 24             	mov    %esi,(%esp)
8010314b:	e8 b0 d0 ff ff       	call   80100200 <brelse>
  for (tail = 0; tail < log.lh.n; tail++) {
80103150:	83 c4 10             	add    $0x10,%esp
80103153:	3b 1d 08 17 11 80    	cmp    0x80111708,%ebx
80103159:	7c 95                	jl     801030f0 <end_op+0xa0>
    write_log();     // Write modified blocks from cache to log
    write_head();    // Write header to disk -- the real commit
8010315b:	e8 60 fd ff ff       	call   80102ec0 <write_head>
    install_trans(); // Now install writes to home locations
80103160:	e8 bb fc ff ff       	call   80102e20 <install_trans>
    log.lh.n = 0;
80103165:	c7 05 08 17 11 80 00 	movl   $0x0,0x80111708
8010316c:	00 00 00 
    write_head();    // Erase the transaction from the log
8010316f:	e8 4c fd ff ff       	call   80102ec0 <write_head>
80103174:	e9 35 ff ff ff       	jmp    801030ae <end_op+0x5e>
80103179:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    wakeup(&log);
80103180:	83 ec 0c             	sub    $0xc,%esp
80103183:	68 c0 16 11 80       	push   $0x801116c0
80103188:	e8 43 12 00 00       	call   801043d0 <wakeup>
  release(&log.lock);
8010318d:	c7 04 24 c0 16 11 80 	movl   $0x801116c0,(%esp)
80103194:	e8 e7 16 00 00       	call   80104880 <release>
80103199:	83 c4 10             	add    $0x10,%esp
}
8010319c:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010319f:	5b                   	pop    %ebx
801031a0:	5e                   	pop    %esi
801031a1:	5f                   	pop    %edi
801031a2:	5d                   	pop    %ebp
801031a3:	c3                   	ret
    panic("log.committing");
801031a4:	83 ec 0c             	sub    $0xc,%esp
801031a7:	68 1f 77 10 80       	push   $0x8010771f
801031ac:	e8 ef d1 ff ff       	call   801003a0 <panic>
801031b1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
801031b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801031bf:	00 

801031c0 <log_write>:
//   modify bp->data[]
//   log_write(bp)
//   brelse(bp)
void
log_write(struct buf *b)
{
801031c0:	55                   	push   %ebp
801031c1:	89 e5                	mov    %esp,%ebp
801031c3:	53                   	push   %ebx
801031c4:	83 ec 04             	sub    $0x4,%esp
  int i;

  if (log.lh.n >= LOGSIZE || log.lh.n >= log.size - 1)
801031c7:	8b 15 08 17 11 80    	mov    0x80111708,%edx
{
801031cd:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if (log.lh.n >= LOGSIZE || log.lh.n >= log.size - 1)
801031d0:	83 fa 1d             	cmp    $0x1d,%edx
801031d3:	7f 7d                	jg     80103252 <log_write+0x92>
801031d5:	a1 f8 16 11 80       	mov    0x801116f8,%eax
801031da:	83 e8 01             	sub    $0x1,%eax
801031dd:	39 c2                	cmp    %eax,%edx
801031df:	7d 71                	jge    80103252 <log_write+0x92>
    panic("too big a transaction");
  if (log.outstanding < 1)
801031e1:	a1 fc 16 11 80       	mov    0x801116fc,%eax
801031e6:	85 c0                	test   %eax,%eax
801031e8:	7e 75                	jle    8010325f <log_write+0x9f>
    panic("log_write outside of trans");

  acquire(&log.lock);
801031ea:	83 ec 0c             	sub    $0xc,%esp
801031ed:	68 c0 16 11 80       	push   $0x801116c0
801031f2:	e8 e9 16 00 00       	call   801048e0 <acquire>
  for (i = 0; i < log.lh.n; i++) {
    if (log.lh.block[i] == b->blockno)   // log absorbtion
      break;
  }
  log.lh.block[i] = b->blockno;
801031f7:	8b 4b 08             	mov    0x8(%ebx),%ecx
  for (i = 0; i < log.lh.n; i++) {
801031fa:	83 c4 10             	add    $0x10,%esp
801031fd:	31 c0                	xor    %eax,%eax
801031ff:	8b 15 08 17 11 80    	mov    0x80111708,%edx
80103205:	85 d2                	test   %edx,%edx
80103207:	7f 0e                	jg     80103217 <log_write+0x57>
80103209:	eb 15                	jmp    80103220 <log_write+0x60>
8010320b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80103210:	83 c0 01             	add    $0x1,%eax
80103213:	39 d0                	cmp    %edx,%eax
80103215:	74 29                	je     80103240 <log_write+0x80>
    if (log.lh.block[i] == b->blockno)   // log absorbtion
80103217:	39 0c 85 0c 17 11 80 	cmp    %ecx,-0x7feee8f4(,%eax,4)
8010321e:	75 f0                	jne    80103210 <log_write+0x50>
  log.lh.block[i] = b->blockno;
80103220:	89 0c 85 0c 17 11 80 	mov    %ecx,-0x7feee8f4(,%eax,4)
  if (i == log.lh.n)
80103227:	39 c2                	cmp    %eax,%edx
80103229:	74 1c                	je     80103247 <log_write+0x87>
    log.lh.n++;
  b->flags |= B_DIRTY; // prevent eviction
8010322b:	83 0b 04             	orl    $0x4,(%ebx)
  release(&log.lock);
}
8010322e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  release(&log.lock);
80103231:	c7 45 08 c0 16 11 80 	movl   $0x801116c0,0x8(%ebp)
}
80103238:	c9                   	leave
  release(&log.lock);
80103239:	e9 42 16 00 00       	jmp    80104880 <release>
8010323e:	66 90                	xchg   %ax,%ax
  log.lh.block[i] = b->blockno;
80103240:	89 0c 95 0c 17 11 80 	mov    %ecx,-0x7feee8f4(,%edx,4)
    log.lh.n++;
80103247:	83 c2 01             	add    $0x1,%edx
8010324a:	89 15 08 17 11 80    	mov    %edx,0x80111708
80103250:	eb d9                	jmp    8010322b <log_write+0x6b>
    panic("too big a transaction");
80103252:	83 ec 0c             	sub    $0xc,%esp
80103255:	68 2e 77 10 80       	push   $0x8010772e
8010325a:	e8 41 d1 ff ff       	call   801003a0 <panic>
    panic("log_write outside of trans");
8010325f:	83 ec 0c             	sub    $0xc,%esp
80103262:	68 44 77 10 80       	push   $0x80107744
80103267:	e8 34 d1 ff ff       	call   801003a0 <panic>
8010326c:	66 90                	xchg   %ax,%ax
8010326e:	66 90                	xchg   %ax,%ax

80103270 <mpmain>:
}

// Common CPU setup code.
static void
mpmain(void)
{
80103270:	55                   	push   %ebp
80103271:	89 e5                	mov    %esp,%ebp
80103273:	53                   	push   %ebx
80103274:	83 ec 04             	sub    $0x4,%esp
  cprintf("cpu%d: starting %d\n", cpuid(), cpuid());
80103277:	e8 84 09 00 00       	call   80103c00 <cpuid>
8010327c:	89 c3                	mov    %eax,%ebx
8010327e:	e8 7d 09 00 00       	call   80103c00 <cpuid>
80103283:	83 ec 04             	sub    $0x4,%esp
80103286:	53                   	push   %ebx
80103287:	50                   	push   %eax
80103288:	68 5f 77 10 80       	push   $0x8010775f
8010328d:	e8 3e d4 ff ff       	call   801006d0 <cprintf>
  idtinit();       // load idt register
80103292:	e8 19 2a 00 00       	call   80105cb0 <idtinit>
  xchg(&(mycpu()->started), 1); // tell startothers() we're up
80103297:	e8 e4 08 00 00       	call   80103b80 <mycpu>
8010329c:	89 c2                	mov    %eax,%edx
xchg(volatile uint *addr, uint newval)
{
  uint result;

  // The + in "+m" denotes a read-modify-write operand.
  asm volatile("lock; xchgl %0, %1" :
8010329e:	b8 01 00 00 00       	mov    $0x1,%eax
801032a3:	f0 87 82 a0 00 00 00 	lock xchg %eax,0xa0(%edx)
  scheduler();     // start running processes
801032aa:	e8 31 0c 00 00       	call   80103ee0 <scheduler>
801032af:	90                   	nop

801032b0 <mpenter>:
{
801032b0:	55                   	push   %ebp
801032b1:	89 e5                	mov    %esp,%ebp
801032b3:	83 ec 08             	sub    $0x8,%esp
  switchkvm();
801032b6:	e8 05 3b 00 00       	call   80106dc0 <switchkvm>
  seginit();
801032bb:	e8 70 3a 00 00       	call   80106d30 <seginit>
  lapicinit();
801032c0:	e8 3b f7 ff ff       	call   80102a00 <lapicinit>
  mpmain();
801032c5:	e8 a6 ff ff ff       	call   80103270 <mpmain>
801032ca:	66 90                	xchg   %ax,%ax
801032cc:	66 90                	xchg   %ax,%ax
801032ce:	66 90                	xchg   %ax,%ax

801032d0 <main>:
{
801032d0:	8d 4c 24 04          	lea    0x4(%esp),%ecx
801032d4:	83 e4 f0             	and    $0xfffffff0,%esp
801032d7:	ff 71 fc             	push   -0x4(%ecx)
801032da:	55                   	push   %ebp
801032db:	89 e5                	mov    %esp,%ebp
801032dd:	53                   	push   %ebx
801032de:	51                   	push   %ecx
  kinit1(end, P2V(4*1024*1024)); // phys page allocator
801032df:	83 ec 08             	sub    $0x8,%esp
801032e2:	68 00 00 40 80       	push   $0x80400000
801032e7:	68 f0 54 11 80       	push   $0x801154f0
801032ec:	e8 2f f5 ff ff       	call   80102820 <kinit1>
  kvmalloc();      // kernel page table
801032f1:	e8 8a 3f 00 00       	call   80107280 <kvmalloc>
  mpinit();        // detect other processors
801032f6:	e8 85 01 00 00       	call   80103480 <mpinit>
  lapicinit();     // interrupt controller
801032fb:	e8 00 f7 ff ff       	call   80102a00 <lapicinit>
  seginit();       // segment descriptors
80103300:	e8 2b 3a 00 00       	call   80106d30 <seginit>
  picinit();       // disable pic
80103305:	e8 56 03 00 00       	call   80103660 <picinit>
  ioapicinit();    // another interrupt controller
8010330a:	e8 b1 f2 ff ff       	call   801025c0 <ioapicinit>
  consoleinit();   // console hardware
8010330f:	e8 ac d7 ff ff       	call   80100ac0 <consoleinit>
  uartinit();      // serial port
80103314:	e8 97 2c 00 00       	call   80105fb0 <uartinit>
  pinit();         // process table
80103319:	e8 42 08 00 00       	call   80103b60 <pinit>
  tvinit();        // trap vectors
8010331e:	e8 dd 28 00 00       	call   80105c00 <tvinit>
  binit();         // buffer cache
80103323:	e8 18 cd ff ff       	call   80100040 <binit>
  fileinit();      // file table
80103328:	e8 73 db ff ff       	call   80100ea0 <fileinit>
  ideinit();       // disk 
8010332d:	e8 5e f0 ff ff       	call   80102390 <ideinit>

  // Write entry code to unused memory at 0x7000.
  // The linker has placed the image of entryother.S in
  // _binary_entryother_start.
  code = P2V(0x7000);
  memmove(code, _binary_entryother_start, (uint)_binary_entryother_size);
80103332:	83 c4 0c             	add    $0xc,%esp
80103335:	68 8a 00 00 00       	push   $0x8a
8010333a:	68 8c a4 10 80       	push   $0x8010a48c
8010333f:	68 00 70 00 80       	push   $0x80007000
80103344:	e8 47 17 00 00       	call   80104a90 <memmove>

  for(c = cpus; c < cpus+ncpu; c++){
80103349:	83 c4 10             	add    $0x10,%esp
8010334c:	69 05 a4 17 11 80 b0 	imul   $0xb0,0x801117a4,%eax
80103353:	00 00 00 
80103356:	05 c0 17 11 80       	add    $0x801117c0,%eax
8010335b:	3d c0 17 11 80       	cmp    $0x801117c0,%eax
80103360:	76 7e                	jbe    801033e0 <main+0x110>
80103362:	bb c0 17 11 80       	mov    $0x801117c0,%ebx
80103367:	eb 20                	jmp    80103389 <main+0xb9>
80103369:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80103370:	69 05 a4 17 11 80 b0 	imul   $0xb0,0x801117a4,%eax
80103377:	00 00 00 
8010337a:	81 c3 b0 00 00 00    	add    $0xb0,%ebx
80103380:	05 c0 17 11 80       	add    $0x801117c0,%eax
80103385:	39 c3                	cmp    %eax,%ebx
80103387:	73 57                	jae    801033e0 <main+0x110>
    if(c == mycpu())  // We've started already.
80103389:	e8 f2 07 00 00       	call   80103b80 <mycpu>
8010338e:	39 d8                	cmp    %ebx,%eax
80103390:	74 de                	je     80103370 <main+0xa0>
      continue;

    // Tell entryother.S what stack to use, where to enter, and what
    // pgdir to use. We cannot use kpgdir yet, because the AP processor
    // is running in low  memory, so we use entrypgdir for the APs too.
    stack = kalloc();
80103392:	e8 f9 f4 ff ff       	call   80102890 <kalloc>
    *(void**)(code-4) = stack + KSTACKSIZE;
    *(void(**)(void))(code-8) = mpenter;
    *(int**)(code-12) = (void *) V2P(entrypgdir);

    lapicstartap(c->apicid, V2P(code));
80103397:	83 ec 08             	sub    $0x8,%esp
    *(void(**)(void))(code-8) = mpenter;
8010339a:	c7 05 f8 6f 00 80 b0 	movl   $0x801032b0,0x80006ff8
801033a1:	32 10 80 
    *(int**)(code-12) = (void *) V2P(entrypgdir);
801033a4:	c7 05 f4 6f 00 80 00 	movl   $0x109000,0x80006ff4
801033ab:	90 10 00 
    *(void**)(code-4) = stack + KSTACKSIZE;
801033ae:	05 00 10 00 00       	add    $0x1000,%eax
801033b3:	a3 fc 6f 00 80       	mov    %eax,0x80006ffc
    lapicstartap(c->apicid, V2P(code));
801033b8:	0f b6 03             	movzbl (%ebx),%eax
801033bb:	68 00 70 00 00       	push   $0x7000
801033c0:	50                   	push   %eax
801033c1:	e8 8a f7 ff ff       	call   80102b50 <lapicstartap>

    // wait for cpu to finish mpmain()
    while(c->started == 0)
801033c6:	83 c4 10             	add    $0x10,%esp
801033c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
801033d0:	8b 83 a0 00 00 00    	mov    0xa0(%ebx),%eax
801033d6:	85 c0                	test   %eax,%eax
801033d8:	74 f6                	je     801033d0 <main+0x100>
801033da:	eb 94                	jmp    80103370 <main+0xa0>
801033dc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  kinit2(P2V(4*1024*1024), P2V(PHYSTOP)); // must come after startothers()
801033e0:	83 ec 08             	sub    $0x8,%esp
801033e3:	68 00 00 00 8e       	push   $0x8e000000
801033e8:	68 00 00 40 80       	push   $0x80400000
801033ed:	e8 ce f3 ff ff       	call   801027c0 <kinit2>
  userinit();      // first user process
801033f2:	e8 59 08 00 00       	call   80103c50 <userinit>
  mpmain();        // finish this processor's setup
801033f7:	e8 74 fe ff ff       	call   80103270 <mpmain>
801033fc:	66 90                	xchg   %ax,%ax
801033fe:	66 90                	xchg   %ax,%ax

80103400 <mpsearch1>:
}

// Look for an MP structure in the len bytes at addr.
static struct mp*
mpsearch1(uint a, int len)
{
80103400:	55                   	push   %ebp
80103401:	89 e5                	mov    %esp,%ebp
80103403:	57                   	push   %edi
80103404:	56                   	push   %esi
  uchar *e, *p, *addr;

  addr = P2V(a);
80103405:	8d b0 00 00 00 80    	lea    -0x80000000(%eax),%esi
{
8010340b:	53                   	push   %ebx
  e = addr+len;
8010340c:	8d 1c 16             	lea    (%esi,%edx,1),%ebx
{
8010340f:	83 ec 0c             	sub    $0xc,%esp
  for(p = addr; p < e; p += sizeof(struct mp))
80103412:	39 de                	cmp    %ebx,%esi
80103414:	72 10                	jb     80103426 <mpsearch1+0x26>
80103416:	eb 58                	jmp    80103470 <mpsearch1+0x70>
80103418:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010341f:	00 
80103420:	89 fe                	mov    %edi,%esi
80103422:	39 df                	cmp    %ebx,%edi
80103424:	73 4a                	jae    80103470 <mpsearch1+0x70>
    if(memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
80103426:	83 ec 04             	sub    $0x4,%esp
80103429:	8d 7e 10             	lea    0x10(%esi),%edi
8010342c:	6a 04                	push   $0x4
8010342e:	68 73 77 10 80       	push   $0x80107773
80103433:	56                   	push   %esi
80103434:	e8 07 16 00 00       	call   80104a40 <memcmp>
80103439:	83 c4 10             	add    $0x10,%esp
8010343c:	85 c0                	test   %eax,%eax
8010343e:	75 e0                	jne    80103420 <mpsearch1+0x20>
80103440:	89 f2                	mov    %esi,%edx
80103442:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80103448:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010344f:	00 
    sum += addr[i];
80103450:	0f b6 0a             	movzbl (%edx),%ecx
  for(i=0; i<len; i++)
80103453:	83 c2 01             	add    $0x1,%edx
    sum += addr[i];
80103456:	01 c8                	add    %ecx,%eax
  for(i=0; i<len; i++)
80103458:	39 fa                	cmp    %edi,%edx
8010345a:	75 f4                	jne    80103450 <mpsearch1+0x50>
    if(memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
8010345c:	84 c0                	test   %al,%al
8010345e:	75 c0                	jne    80103420 <mpsearch1+0x20>
      return (struct mp*)p;
  return 0;
}
80103460:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103463:	89 f0                	mov    %esi,%eax
80103465:	5b                   	pop    %ebx
80103466:	5e                   	pop    %esi
80103467:	5f                   	pop    %edi
80103468:	5d                   	pop    %ebp
80103469:	c3                   	ret
8010346a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80103470:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
80103473:	31 f6                	xor    %esi,%esi
}
80103475:	5b                   	pop    %ebx
80103476:	89 f0                	mov    %esi,%eax
80103478:	5e                   	pop    %esi
80103479:	5f                   	pop    %edi
8010347a:	5d                   	pop    %ebp
8010347b:	c3                   	ret
8010347c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80103480 <mpinit>:
  return conf;
}

void
mpinit(void)
{
80103480:	55                   	push   %ebp
80103481:	89 e5                	mov    %esp,%ebp
80103483:	57                   	push   %edi
80103484:	56                   	push   %esi
80103485:	53                   	push   %ebx
80103486:	83 ec 1c             	sub    $0x1c,%esp
  if((p = ((bda[0x0F]<<8)| bda[0x0E]) << 4)){
80103489:	0f b6 05 0f 04 00 80 	movzbl 0x8000040f,%eax
80103490:	0f b6 15 0e 04 00 80 	movzbl 0x8000040e,%edx
80103497:	c1 e0 08             	shl    $0x8,%eax
8010349a:	09 d0                	or     %edx,%eax
8010349c:	c1 e0 04             	shl    $0x4,%eax
8010349f:	75 1b                	jne    801034bc <mpinit+0x3c>
    p = ((bda[0x14]<<8)|bda[0x13])*1024;
801034a1:	0f b6 05 14 04 00 80 	movzbl 0x80000414,%eax
801034a8:	0f b6 15 13 04 00 80 	movzbl 0x80000413,%edx
801034af:	c1 e0 08             	shl    $0x8,%eax
801034b2:	09 d0                	or     %edx,%eax
801034b4:	c1 e0 0a             	shl    $0xa,%eax
    if((mp = mpsearch1(p-1024, 1024)))
801034b7:	2d 00 04 00 00       	sub    $0x400,%eax
    if((mp = mpsearch1(p, 1024)))
801034bc:	ba 00 04 00 00       	mov    $0x400,%edx
801034c1:	e8 3a ff ff ff       	call   80103400 <mpsearch1>
801034c6:	89 c3                	mov    %eax,%ebx
801034c8:	85 c0                	test   %eax,%eax
801034ca:	0f 84 38 01 00 00    	je     80103608 <mpinit+0x188>
  if((mp = mpsearch()) == 0 || mp->physaddr == 0)
801034d0:	8b 73 04             	mov    0x4(%ebx),%esi
801034d3:	85 f6                	test   %esi,%esi
801034d5:	0f 84 1d 01 00 00    	je     801035f8 <mpinit+0x178>
  if(memcmp(conf, "PCMP", 4) != 0)
801034db:	83 ec 04             	sub    $0x4,%esp
  conf = (struct mpconf*) P2V((uint) mp->physaddr);
801034de:	8d 86 00 00 00 80    	lea    -0x80000000(%esi),%eax
801034e4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  if(memcmp(conf, "PCMP", 4) != 0)
801034e7:	6a 04                	push   $0x4
801034e9:	68 78 77 10 80       	push   $0x80107778
801034ee:	50                   	push   %eax
801034ef:	e8 4c 15 00 00       	call   80104a40 <memcmp>
801034f4:	83 c4 10             	add    $0x10,%esp
801034f7:	89 c2                	mov    %eax,%edx
801034f9:	85 c0                	test   %eax,%eax
801034fb:	0f 85 f7 00 00 00    	jne    801035f8 <mpinit+0x178>
  if(conf->version != 1 && conf->version != 4)
80103501:	0f b6 86 06 00 00 80 	movzbl -0x7ffffffa(%esi),%eax
80103508:	3c 01                	cmp    $0x1,%al
8010350a:	74 08                	je     80103514 <mpinit+0x94>
8010350c:	3c 04                	cmp    $0x4,%al
8010350e:	0f 85 e4 00 00 00    	jne    801035f8 <mpinit+0x178>
  if(sum((uchar*)conf, conf->length) != 0)
80103514:	0f b7 8e 04 00 00 80 	movzwl -0x7ffffffc(%esi),%ecx
  for(i=0; i<len; i++)
8010351b:	66 85 c9             	test   %cx,%cx
8010351e:	74 28                	je     80103548 <mpinit+0xc8>
80103520:	89 f0                	mov    %esi,%eax
80103522:	8d 3c 31             	lea    (%ecx,%esi,1),%edi
80103525:	8d 76 00             	lea    0x0(%esi),%esi
80103528:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010352f:	00 
    sum += addr[i];
80103530:	0f b6 88 00 00 00 80 	movzbl -0x80000000(%eax),%ecx
  for(i=0; i<len; i++)
80103537:	83 c0 01             	add    $0x1,%eax
    sum += addr[i];
8010353a:	01 ca                	add    %ecx,%edx
  for(i=0; i<len; i++)
8010353c:	39 c7                	cmp    %eax,%edi
8010353e:	75 f0                	jne    80103530 <mpinit+0xb0>
  if(sum((uchar*)conf, conf->length) != 0)
80103540:	84 d2                	test   %dl,%dl
80103542:	0f 85 b0 00 00 00    	jne    801035f8 <mpinit+0x178>
  struct mpioapic *ioapic;

  if((conf = mpconfig(&mp)) == 0)
    panic("Expect to run on an SMP");
  ismp = 1;
  lapic = (uint*)conf->lapicaddr;
80103548:	8b 86 24 00 00 80    	mov    -0x7fffffdc(%esi),%eax
  for(p=(uchar*)(conf+1), e=(uchar*)conf+conf->length; p<e; ){
8010354e:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  lapic = (uint*)conf->lapicaddr;
80103551:	a3 a0 16 11 80       	mov    %eax,0x801116a0
  for(p=(uchar*)(conf+1), e=(uchar*)conf+conf->length; p<e; ){
80103556:	0f b7 8e 04 00 00 80 	movzwl -0x7ffffffc(%esi),%ecx
8010355d:	8d 86 2c 00 00 80    	lea    -0x7fffffd4(%esi),%eax
80103563:	01 f9                	add    %edi,%ecx
80103565:	39 c8                	cmp    %ecx,%eax
80103567:	72 12                	jb     8010357b <mpinit+0xfb>
80103569:	eb 36                	jmp    801035a1 <mpinit+0x121>
8010356b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    switch(*p){
80103570:	84 d2                	test   %dl,%dl
80103572:	74 54                	je     801035c8 <mpinit+0x148>
      p += sizeof(struct mpioapic);
      continue;
    case MPBUS:
    case MPIOINTR:
    case MPLINTR:
      p += 8;
80103574:	83 c0 08             	add    $0x8,%eax
  for(p=(uchar*)(conf+1), e=(uchar*)conf+conf->length; p<e; ){
80103577:	39 c8                	cmp    %ecx,%eax
80103579:	73 26                	jae    801035a1 <mpinit+0x121>
    switch(*p){
8010357b:	0f b6 10             	movzbl (%eax),%edx
8010357e:	80 fa 02             	cmp    $0x2,%dl
80103581:	74 0d                	je     80103590 <mpinit+0x110>
80103583:	76 eb                	jbe    80103570 <mpinit+0xf0>
80103585:	83 ea 03             	sub    $0x3,%edx
80103588:	80 fa 01             	cmp    $0x1,%dl
8010358b:	76 e7                	jbe    80103574 <mpinit+0xf4>
8010358d:	eb fe                	jmp    8010358d <mpinit+0x10d>
8010358f:	90                   	nop
      ioapicid = ioapic->apicno;
80103590:	0f b6 50 01          	movzbl 0x1(%eax),%edx
      p += sizeof(struct mpioapic);
80103594:	83 c0 08             	add    $0x8,%eax
      ioapicid = ioapic->apicno;
80103597:	88 15 a0 17 11 80    	mov    %dl,0x801117a0
  for(p=(uchar*)(conf+1), e=(uchar*)conf+conf->length; p<e; ){
8010359d:	39 c8                	cmp    %ecx,%eax
8010359f:	72 da                	jb     8010357b <mpinit+0xfb>
    }
  }
  if(!ismp)
    panic("Didn't find a suitable machine");

  if(mp->imcrp){
801035a1:	80 7b 0c 00          	cmpb   $0x0,0xc(%ebx)
801035a5:	74 15                	je     801035bc <mpinit+0x13c>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801035a7:	b8 70 00 00 00       	mov    $0x70,%eax
801035ac:	ba 22 00 00 00       	mov    $0x22,%edx
801035b1:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801035b2:	ba 23 00 00 00       	mov    $0x23,%edx
801035b7:	ec                   	in     (%dx),%al
    // Bochs doesn't support IMCR, so this doesn't run on Bochs.
    // But it would on real hardware.
    outb(0x22, 0x70);   // Select IMCR
    outb(0x23, inb(0x23) | 1);  // Mask external interrupts.
801035b8:	83 c8 01             	or     $0x1,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801035bb:	ee                   	out    %al,(%dx)
  }
}
801035bc:	8d 65 f4             	lea    -0xc(%ebp),%esp
801035bf:	5b                   	pop    %ebx
801035c0:	5e                   	pop    %esi
801035c1:	5f                   	pop    %edi
801035c2:	5d                   	pop    %ebp
801035c3:	c3                   	ret
801035c4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
      if(ncpu < NCPU) {
801035c8:	8b 35 a4 17 11 80    	mov    0x801117a4,%esi
801035ce:	83 fe 07             	cmp    $0x7,%esi
801035d1:	7f 19                	jg     801035ec <mpinit+0x16c>
        cpus[ncpu].apicid = proc->apicid;  // apicid may differ from ncpu
801035d3:	69 fe b0 00 00 00    	imul   $0xb0,%esi,%edi
801035d9:	0f b6 50 01          	movzbl 0x1(%eax),%edx
        ncpu++;
801035dd:	83 c6 01             	add    $0x1,%esi
801035e0:	89 35 a4 17 11 80    	mov    %esi,0x801117a4
        cpus[ncpu].apicid = proc->apicid;  // apicid may differ from ncpu
801035e6:	88 97 c0 17 11 80    	mov    %dl,-0x7feee840(%edi)
      p += sizeof(struct mpproc);
801035ec:	83 c0 14             	add    $0x14,%eax
      continue;
801035ef:	eb 86                	jmp    80103577 <mpinit+0xf7>
801035f1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    panic("Expect to run on an SMP");
801035f8:	83 ec 0c             	sub    $0xc,%esp
801035fb:	68 7d 77 10 80       	push   $0x8010777d
80103600:	e8 9b cd ff ff       	call   801003a0 <panic>
80103605:	8d 76 00             	lea    0x0(%esi),%esi
{
80103608:	bb 00 00 0f 80       	mov    $0x800f0000,%ebx
8010360d:	eb 0b                	jmp    8010361a <mpinit+0x19a>
8010360f:	90                   	nop
  for(p = addr; p < e; p += sizeof(struct mp))
80103610:	89 f3                	mov    %esi,%ebx
80103612:	81 fe 00 00 10 80    	cmp    $0x80100000,%esi
80103618:	74 de                	je     801035f8 <mpinit+0x178>
    if(memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
8010361a:	83 ec 04             	sub    $0x4,%esp
8010361d:	8d 73 10             	lea    0x10(%ebx),%esi
80103620:	6a 04                	push   $0x4
80103622:	68 73 77 10 80       	push   $0x80107773
80103627:	53                   	push   %ebx
80103628:	e8 13 14 00 00       	call   80104a40 <memcmp>
8010362d:	83 c4 10             	add    $0x10,%esp
80103630:	85 c0                	test   %eax,%eax
80103632:	75 dc                	jne    80103610 <mpinit+0x190>
80103634:	89 da                	mov    %ebx,%edx
80103636:	66 90                	xchg   %ax,%ax
80103638:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010363f:	00 
    sum += addr[i];
80103640:	0f b6 0a             	movzbl (%edx),%ecx
  for(i=0; i<len; i++)
80103643:	83 c2 01             	add    $0x1,%edx
    sum += addr[i];
80103646:	01 c8                	add    %ecx,%eax
  for(i=0; i<len; i++)
80103648:	39 d6                	cmp    %edx,%esi
8010364a:	75 f4                	jne    80103640 <mpinit+0x1c0>
    if(memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
8010364c:	84 c0                	test   %al,%al
8010364e:	75 c0                	jne    80103610 <mpinit+0x190>
80103650:	e9 7b fe ff ff       	jmp    801034d0 <mpinit+0x50>
80103655:	66 90                	xchg   %ax,%ax
80103657:	66 90                	xchg   %ax,%ax
80103659:	66 90                	xchg   %ax,%ax
8010365b:	66 90                	xchg   %ax,%ax
8010365d:	66 90                	xchg   %ax,%ax
8010365f:	90                   	nop

80103660 <picinit>:
80103660:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80103665:	ba 21 00 00 00       	mov    $0x21,%edx
8010366a:	ee                   	out    %al,(%dx)
8010366b:	ba a1 00 00 00       	mov    $0xa1,%edx
80103670:	ee                   	out    %al,(%dx)
picinit(void)
{
  // mask all interrupts
  outb(IO_PIC1+1, 0xFF);
  outb(IO_PIC2+1, 0xFF);
}
80103671:	c3                   	ret
80103672:	66 90                	xchg   %ax,%ax
80103674:	66 90                	xchg   %ax,%ax
80103676:	66 90                	xchg   %ax,%ax
80103678:	66 90                	xchg   %ax,%ax
8010367a:	66 90                	xchg   %ax,%ax
8010367c:	66 90                	xchg   %ax,%ax
8010367e:	66 90                	xchg   %ax,%ax

80103680 <pipealloc>:
  int writeopen;  // write fd is still open
};

int
pipealloc(struct file **f0, struct file **f1)
{
80103680:	55                   	push   %ebp
80103681:	89 e5                	mov    %esp,%ebp
80103683:	57                   	push   %edi
80103684:	56                   	push   %esi
80103685:	53                   	push   %ebx
80103686:	83 ec 0c             	sub    $0xc,%esp
80103689:	8b 75 08             	mov    0x8(%ebp),%esi
8010368c:	8b 7d 0c             	mov    0xc(%ebp),%edi
  struct pipe *p;

  p = 0;
  *f0 = *f1 = 0;
8010368f:	c7 07 00 00 00 00    	movl   $0x0,(%edi)
80103695:	c7 06 00 00 00 00    	movl   $0x0,(%esi)
  if((*f0 = filealloc()) == 0 || (*f1 = filealloc()) == 0)
8010369b:	e8 20 d8 ff ff       	call   80100ec0 <filealloc>
801036a0:	89 06                	mov    %eax,(%esi)
801036a2:	85 c0                	test   %eax,%eax
801036a4:	0f 84 a5 00 00 00    	je     8010374f <pipealloc+0xcf>
801036aa:	e8 11 d8 ff ff       	call   80100ec0 <filealloc>
801036af:	89 07                	mov    %eax,(%edi)
801036b1:	85 c0                	test   %eax,%eax
801036b3:	0f 84 84 00 00 00    	je     8010373d <pipealloc+0xbd>
    goto bad;
  if((p = (struct pipe*)kalloc()) == 0)
801036b9:	e8 d2 f1 ff ff       	call   80102890 <kalloc>
801036be:	89 c3                	mov    %eax,%ebx
801036c0:	85 c0                	test   %eax,%eax
801036c2:	0f 84 a0 00 00 00    	je     80103768 <pipealloc+0xe8>
    goto bad;
  p->readopen = 1;
801036c8:	c7 80 3c 02 00 00 01 	movl   $0x1,0x23c(%eax)
801036cf:	00 00 00 
  p->writeopen = 1;
  p->nwrite = 0;
  p->nread = 0;
  initlock(&p->lock, "pipe");
801036d2:	83 ec 08             	sub    $0x8,%esp
  p->writeopen = 1;
801036d5:	c7 80 40 02 00 00 01 	movl   $0x1,0x240(%eax)
801036dc:	00 00 00 
  p->nwrite = 0;
801036df:	c7 80 38 02 00 00 00 	movl   $0x0,0x238(%eax)
801036e6:	00 00 00 
  p->nread = 0;
801036e9:	c7 80 34 02 00 00 00 	movl   $0x0,0x234(%eax)
801036f0:	00 00 00 
  initlock(&p->lock, "pipe");
801036f3:	68 95 77 10 80       	push   $0x80107795
801036f8:	50                   	push   %eax
801036f9:	e8 c2 0f 00 00       	call   801046c0 <initlock>
  (*f0)->type = FD_PIPE;
801036fe:	8b 06                	mov    (%esi),%eax
  (*f0)->pipe = p;
  (*f1)->type = FD_PIPE;
  (*f1)->readable = 0;
  (*f1)->writable = 1;
  (*f1)->pipe = p;
  return 0;
80103700:	83 c4 10             	add    $0x10,%esp
  (*f0)->type = FD_PIPE;
80103703:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  (*f0)->readable = 1;
80103709:	8b 06                	mov    (%esi),%eax
8010370b:	c6 40 08 01          	movb   $0x1,0x8(%eax)
  (*f0)->writable = 0;
8010370f:	8b 06                	mov    (%esi),%eax
80103711:	c6 40 09 00          	movb   $0x0,0x9(%eax)
  (*f0)->pipe = p;
80103715:	8b 06                	mov    (%esi),%eax
80103717:	89 58 0c             	mov    %ebx,0xc(%eax)
  (*f1)->type = FD_PIPE;
8010371a:	8b 07                	mov    (%edi),%eax
8010371c:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  (*f1)->readable = 0;
80103722:	8b 07                	mov    (%edi),%eax
80103724:	c6 40 08 00          	movb   $0x0,0x8(%eax)
  (*f1)->writable = 1;
80103728:	8b 07                	mov    (%edi),%eax
8010372a:	c6 40 09 01          	movb   $0x1,0x9(%eax)
  (*f1)->pipe = p;
8010372e:	8b 07                	mov    (%edi),%eax
80103730:	89 58 0c             	mov    %ebx,0xc(%eax)
  return 0;
80103733:	31 c0                	xor    %eax,%eax
  if(*f0)
    fileclose(*f0);
  if(*f1)
    fileclose(*f1);
  return -1;
}
80103735:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103738:	5b                   	pop    %ebx
80103739:	5e                   	pop    %esi
8010373a:	5f                   	pop    %edi
8010373b:	5d                   	pop    %ebp
8010373c:	c3                   	ret
  if(*f0)
8010373d:	8b 06                	mov    (%esi),%eax
8010373f:	85 c0                	test   %eax,%eax
80103741:	74 1e                	je     80103761 <pipealloc+0xe1>
    fileclose(*f0);
80103743:	83 ec 0c             	sub    $0xc,%esp
80103746:	50                   	push   %eax
80103747:	e8 34 d8 ff ff       	call   80100f80 <fileclose>
8010374c:	83 c4 10             	add    $0x10,%esp
  if(*f1)
8010374f:	8b 07                	mov    (%edi),%eax
80103751:	85 c0                	test   %eax,%eax
80103753:	74 0c                	je     80103761 <pipealloc+0xe1>
    fileclose(*f1);
80103755:	83 ec 0c             	sub    $0xc,%esp
80103758:	50                   	push   %eax
80103759:	e8 22 d8 ff ff       	call   80100f80 <fileclose>
8010375e:	83 c4 10             	add    $0x10,%esp
  return -1;
80103761:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80103766:	eb cd                	jmp    80103735 <pipealloc+0xb5>
  if(*f0)
80103768:	8b 06                	mov    (%esi),%eax
8010376a:	85 c0                	test   %eax,%eax
8010376c:	75 d5                	jne    80103743 <pipealloc+0xc3>
8010376e:	eb df                	jmp    8010374f <pipealloc+0xcf>

80103770 <pipeclose>:

void
pipeclose(struct pipe *p, int writable)
{
80103770:	55                   	push   %ebp
80103771:	89 e5                	mov    %esp,%ebp
80103773:	56                   	push   %esi
80103774:	53                   	push   %ebx
80103775:	8b 5d 08             	mov    0x8(%ebp),%ebx
80103778:	8b 75 0c             	mov    0xc(%ebp),%esi
  acquire(&p->lock);
8010377b:	83 ec 0c             	sub    $0xc,%esp
8010377e:	53                   	push   %ebx
8010377f:	e8 5c 11 00 00       	call   801048e0 <acquire>
  if(writable){
80103784:	83 c4 10             	add    $0x10,%esp
80103787:	85 f6                	test   %esi,%esi
80103789:	74 45                	je     801037d0 <pipeclose+0x60>
    p->writeopen = 0;
    wakeup(&p->nread);
8010378b:	83 ec 0c             	sub    $0xc,%esp
8010378e:	8d 83 34 02 00 00    	lea    0x234(%ebx),%eax
    p->writeopen = 0;
80103794:	c7 83 40 02 00 00 00 	movl   $0x0,0x240(%ebx)
8010379b:	00 00 00 
    wakeup(&p->nread);
8010379e:	50                   	push   %eax
8010379f:	e8 2c 0c 00 00       	call   801043d0 <wakeup>
801037a4:	83 c4 10             	add    $0x10,%esp
  } else {
    p->readopen = 0;
    wakeup(&p->nwrite);
  }
  if(p->readopen == 0 && p->writeopen == 0){
801037a7:	8b 93 3c 02 00 00    	mov    0x23c(%ebx),%edx
801037ad:	85 d2                	test   %edx,%edx
801037af:	75 0a                	jne    801037bb <pipeclose+0x4b>
801037b1:	8b 83 40 02 00 00    	mov    0x240(%ebx),%eax
801037b7:	85 c0                	test   %eax,%eax
801037b9:	74 35                	je     801037f0 <pipeclose+0x80>
    release(&p->lock);
    kfree((char*)p);
  } else
    release(&p->lock);
801037bb:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
801037be:	8d 65 f8             	lea    -0x8(%ebp),%esp
801037c1:	5b                   	pop    %ebx
801037c2:	5e                   	pop    %esi
801037c3:	5d                   	pop    %ebp
    release(&p->lock);
801037c4:	e9 b7 10 00 00       	jmp    80104880 <release>
801037c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    wakeup(&p->nwrite);
801037d0:	83 ec 0c             	sub    $0xc,%esp
801037d3:	8d 83 38 02 00 00    	lea    0x238(%ebx),%eax
    p->readopen = 0;
801037d9:	c7 83 3c 02 00 00 00 	movl   $0x0,0x23c(%ebx)
801037e0:	00 00 00 
    wakeup(&p->nwrite);
801037e3:	50                   	push   %eax
801037e4:	e8 e7 0b 00 00       	call   801043d0 <wakeup>
801037e9:	83 c4 10             	add    $0x10,%esp
801037ec:	eb b9                	jmp    801037a7 <pipeclose+0x37>
801037ee:	66 90                	xchg   %ax,%ax
    release(&p->lock);
801037f0:	83 ec 0c             	sub    $0xc,%esp
801037f3:	53                   	push   %ebx
801037f4:	e8 87 10 00 00       	call   80104880 <release>
    kfree((char*)p);
801037f9:	83 c4 10             	add    $0x10,%esp
801037fc:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
801037ff:	8d 65 f8             	lea    -0x8(%ebp),%esp
80103802:	5b                   	pop    %ebx
80103803:	5e                   	pop    %esi
80103804:	5d                   	pop    %ebp
    kfree((char*)p);
80103805:	e9 b6 ee ff ff       	jmp    801026c0 <kfree>
8010380a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80103810 <pipewrite>:

//PAGEBREAK: 40
int
pipewrite(struct pipe *p, char *addr, int n)
{
80103810:	55                   	push   %ebp
80103811:	89 e5                	mov    %esp,%ebp
80103813:	57                   	push   %edi
80103814:	56                   	push   %esi
80103815:	53                   	push   %ebx
80103816:	83 ec 28             	sub    $0x28,%esp
80103819:	8b 5d 08             	mov    0x8(%ebp),%ebx
8010381c:	8b 7d 10             	mov    0x10(%ebp),%edi
  int i;

  acquire(&p->lock);
8010381f:	53                   	push   %ebx
80103820:	e8 bb 10 00 00       	call   801048e0 <acquire>
  for(i = 0; i < n; i++){
80103825:	83 c4 10             	add    $0x10,%esp
80103828:	85 ff                	test   %edi,%edi
8010382a:	0f 8e cc 00 00 00    	jle    801038fc <pipewrite+0xec>
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
80103830:	8b 83 38 02 00 00    	mov    0x238(%ebx),%eax
80103836:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80103839:	89 7d 10             	mov    %edi,0x10(%ebp)
8010383c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
8010383f:	8d 34 39             	lea    (%ecx,%edi,1),%esi
80103842:	89 75 e0             	mov    %esi,-0x20(%ebp)
      if(p->readopen == 0 || myproc()->killed){
        release(&p->lock);
        return -1;
      }
      wakeup(&p->nread);
80103845:	8d b3 34 02 00 00    	lea    0x234(%ebx),%esi
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
8010384b:	8b 83 34 02 00 00    	mov    0x234(%ebx),%eax
      sleep(&p->nwrite, &p->lock);  //DOC: pipewrite-sleep
80103851:	8d bb 38 02 00 00    	lea    0x238(%ebx),%edi
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
80103857:	8d 90 00 02 00 00    	lea    0x200(%eax),%edx
8010385d:	39 55 e4             	cmp    %edx,-0x1c(%ebp)
80103860:	0f 85 b4 00 00 00    	jne    8010391a <pipewrite+0x10a>
80103866:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
80103869:	eb 3b                	jmp    801038a6 <pipewrite+0x96>
8010386b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      if(p->readopen == 0 || myproc()->killed){
80103870:	e8 ab 03 00 00       	call   80103c20 <myproc>
80103875:	8b 48 24             	mov    0x24(%eax),%ecx
80103878:	85 c9                	test   %ecx,%ecx
8010387a:	75 34                	jne    801038b0 <pipewrite+0xa0>
      wakeup(&p->nread);
8010387c:	83 ec 0c             	sub    $0xc,%esp
8010387f:	56                   	push   %esi
80103880:	e8 4b 0b 00 00       	call   801043d0 <wakeup>
      sleep(&p->nwrite, &p->lock);  //DOC: pipewrite-sleep
80103885:	58                   	pop    %eax
80103886:	5a                   	pop    %edx
80103887:	53                   	push   %ebx
80103888:	57                   	push   %edi
80103889:	e8 82 0a 00 00       	call   80104310 <sleep>
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
8010388e:	8b 83 34 02 00 00    	mov    0x234(%ebx),%eax
80103894:	8b 93 38 02 00 00    	mov    0x238(%ebx),%edx
8010389a:	83 c4 10             	add    $0x10,%esp
8010389d:	05 00 02 00 00       	add    $0x200,%eax
801038a2:	39 c2                	cmp    %eax,%edx
801038a4:	75 2a                	jne    801038d0 <pipewrite+0xc0>
      if(p->readopen == 0 || myproc()->killed){
801038a6:	8b 83 3c 02 00 00    	mov    0x23c(%ebx),%eax
801038ac:	85 c0                	test   %eax,%eax
801038ae:	75 c0                	jne    80103870 <pipewrite+0x60>
        release(&p->lock);
801038b0:	83 ec 0c             	sub    $0xc,%esp
801038b3:	53                   	push   %ebx
801038b4:	e8 c7 0f 00 00       	call   80104880 <release>
        return -1;
801038b9:	83 c4 10             	add    $0x10,%esp
801038bc:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
    p->data[p->nwrite++ % PIPESIZE] = addr[i];
  }
  wakeup(&p->nread);  //DOC: pipewrite-wakeup1
  release(&p->lock);
  return n;
}
801038c1:	8d 65 f4             	lea    -0xc(%ebp),%esp
801038c4:	5b                   	pop    %ebx
801038c5:	5e                   	pop    %esi
801038c6:	5f                   	pop    %edi
801038c7:	5d                   	pop    %ebp
801038c8:	c3                   	ret
801038c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
801038d0:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
    p->data[p->nwrite++ % PIPESIZE] = addr[i];
801038d3:	8d 42 01             	lea    0x1(%edx),%eax
801038d6:	81 e2 ff 01 00 00    	and    $0x1ff,%edx
  for(i = 0; i < n; i++){
801038dc:	83 c1 01             	add    $0x1,%ecx
    p->data[p->nwrite++ % PIPESIZE] = addr[i];
801038df:	89 83 38 02 00 00    	mov    %eax,0x238(%ebx)
801038e5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
801038e8:	0f b6 41 ff          	movzbl -0x1(%ecx),%eax
801038ec:	88 44 13 34          	mov    %al,0x34(%ebx,%edx,1)
  for(i = 0; i < n; i++){
801038f0:	3b 4d e0             	cmp    -0x20(%ebp),%ecx
801038f3:	0f 85 52 ff ff ff    	jne    8010384b <pipewrite+0x3b>
801038f9:	8b 7d 10             	mov    0x10(%ebp),%edi
  wakeup(&p->nread);  //DOC: pipewrite-wakeup1
801038fc:	83 ec 0c             	sub    $0xc,%esp
801038ff:	8d 83 34 02 00 00    	lea    0x234(%ebx),%eax
80103905:	50                   	push   %eax
80103906:	e8 c5 0a 00 00       	call   801043d0 <wakeup>
  release(&p->lock);
8010390b:	89 1c 24             	mov    %ebx,(%esp)
8010390e:	e8 6d 0f 00 00       	call   80104880 <release>
  return n;
80103913:	83 c4 10             	add    $0x10,%esp
80103916:	89 f8                	mov    %edi,%eax
80103918:	eb a7                	jmp    801038c1 <pipewrite+0xb1>
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
8010391a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
8010391d:	eb b4                	jmp    801038d3 <pipewrite+0xc3>
8010391f:	90                   	nop

80103920 <piperead>:

int
piperead(struct pipe *p, char *addr, int n)
{
80103920:	55                   	push   %ebp
80103921:	89 e5                	mov    %esp,%ebp
80103923:	57                   	push   %edi
80103924:	56                   	push   %esi
80103925:	53                   	push   %ebx
80103926:	83 ec 18             	sub    $0x18,%esp
80103929:	8b 75 08             	mov    0x8(%ebp),%esi
8010392c:	8b 7d 0c             	mov    0xc(%ebp),%edi
  int i;

  acquire(&p->lock);
8010392f:	56                   	push   %esi
80103930:	8d 9e 34 02 00 00    	lea    0x234(%esi),%ebx
80103936:	e8 a5 0f 00 00       	call   801048e0 <acquire>
  while(p->nread == p->nwrite && p->writeopen){  //DOC: pipe-empty
8010393b:	8b 86 34 02 00 00    	mov    0x234(%esi),%eax
80103941:	83 c4 10             	add    $0x10,%esp
80103944:	3b 86 38 02 00 00    	cmp    0x238(%esi),%eax
8010394a:	74 2f                	je     8010397b <piperead+0x5b>
8010394c:	eb 37                	jmp    80103985 <piperead+0x65>
8010394e:	66 90                	xchg   %ax,%ax
    if(myproc()->killed){
80103950:	e8 cb 02 00 00       	call   80103c20 <myproc>
80103955:	8b 40 24             	mov    0x24(%eax),%eax
80103958:	85 c0                	test   %eax,%eax
8010395a:	0f 85 b0 00 00 00    	jne    80103a10 <piperead+0xf0>
      release(&p->lock);
      return -1;
    }
    sleep(&p->nread, &p->lock); //DOC: piperead-sleep
80103960:	83 ec 08             	sub    $0x8,%esp
80103963:	56                   	push   %esi
80103964:	53                   	push   %ebx
80103965:	e8 a6 09 00 00       	call   80104310 <sleep>
  while(p->nread == p->nwrite && p->writeopen){  //DOC: pipe-empty
8010396a:	8b 86 34 02 00 00    	mov    0x234(%esi),%eax
80103970:	83 c4 10             	add    $0x10,%esp
80103973:	3b 86 38 02 00 00    	cmp    0x238(%esi),%eax
80103979:	75 0a                	jne    80103985 <piperead+0x65>
8010397b:	8b 96 40 02 00 00    	mov    0x240(%esi),%edx
80103981:	85 d2                	test   %edx,%edx
80103983:	75 cb                	jne    80103950 <piperead+0x30>
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
80103985:	8b 4d 10             	mov    0x10(%ebp),%ecx
80103988:	31 db                	xor    %ebx,%ebx
8010398a:	85 c9                	test   %ecx,%ecx
8010398c:	7f 56                	jg     801039e4 <piperead+0xc4>
8010398e:	eb 5c                	jmp    801039ec <piperead+0xcc>
80103990:	eb 2e                	jmp    801039c0 <piperead+0xa0>
80103992:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80103998:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010399f:	00 
801039a0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801039a7:	00 
801039a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801039af:	00 
801039b0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801039b7:	00 
801039b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801039bf:	00 
    if(p->nread == p->nwrite)
      break;
    addr[i] = p->data[p->nread++ % PIPESIZE];
801039c0:	8d 48 01             	lea    0x1(%eax),%ecx
801039c3:	25 ff 01 00 00       	and    $0x1ff,%eax
801039c8:	89 8e 34 02 00 00    	mov    %ecx,0x234(%esi)
801039ce:	0f b6 44 06 34       	movzbl 0x34(%esi,%eax,1),%eax
801039d3:	88 04 1f             	mov    %al,(%edi,%ebx,1)
  for(i = 0; i < n; i++){  //DOC: piperead-copy
801039d6:	83 c3 01             	add    $0x1,%ebx
801039d9:	39 5d 10             	cmp    %ebx,0x10(%ebp)
801039dc:	74 0e                	je     801039ec <piperead+0xcc>
801039de:	8b 86 34 02 00 00    	mov    0x234(%esi),%eax
    if(p->nread == p->nwrite)
801039e4:	3b 86 38 02 00 00    	cmp    0x238(%esi),%eax
801039ea:	75 d4                	jne    801039c0 <piperead+0xa0>
  }
  wakeup(&p->nwrite);  //DOC: piperead-wakeup
801039ec:	83 ec 0c             	sub    $0xc,%esp
801039ef:	8d 86 38 02 00 00    	lea    0x238(%esi),%eax
801039f5:	50                   	push   %eax
801039f6:	e8 d5 09 00 00       	call   801043d0 <wakeup>
  release(&p->lock);
801039fb:	89 34 24             	mov    %esi,(%esp)
801039fe:	e8 7d 0e 00 00       	call   80104880 <release>
  return i;
80103a03:	83 c4 10             	add    $0x10,%esp
}
80103a06:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103a09:	89 d8                	mov    %ebx,%eax
80103a0b:	5b                   	pop    %ebx
80103a0c:	5e                   	pop    %esi
80103a0d:	5f                   	pop    %edi
80103a0e:	5d                   	pop    %ebp
80103a0f:	c3                   	ret
      release(&p->lock);
80103a10:	83 ec 0c             	sub    $0xc,%esp
      return -1;
80103a13:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
      release(&p->lock);
80103a18:	56                   	push   %esi
80103a19:	e8 62 0e 00 00       	call   80104880 <release>
      return -1;
80103a1e:	83 c4 10             	add    $0x10,%esp
}
80103a21:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103a24:	89 d8                	mov    %ebx,%eax
80103a26:	5b                   	pop    %ebx
80103a27:	5e                   	pop    %esi
80103a28:	5f                   	pop    %edi
80103a29:	5d                   	pop    %ebp
80103a2a:	c3                   	ret
80103a2b:	66 90                	xchg   %ax,%ax
80103a2d:	66 90                	xchg   %ax,%ax
80103a2f:	66 90                	xchg   %ax,%ax
80103a31:	66 90                	xchg   %ax,%ax
80103a33:	66 90                	xchg   %ax,%ax
80103a35:	66 90                	xchg   %ax,%ax
80103a37:	66 90                	xchg   %ax,%ax
80103a39:	66 90                	xchg   %ax,%ax
80103a3b:	66 90                	xchg   %ax,%ax
80103a3d:	66 90                	xchg   %ax,%ax
80103a3f:	90                   	nop

80103a40 <allocproc>:
// If found, change state to EMBRYO and initialize
// state required to run in the kernel.
// Otherwise return 0.
static struct proc*
allocproc(void)
{
80103a40:	55                   	push   %ebp
80103a41:	89 e5                	mov    %esp,%ebp
80103a43:	53                   	push   %ebx
  struct proc *p;
  char *sp;

  acquire(&ptable.lock);

  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
80103a44:	bb 74 1d 11 80       	mov    $0x80111d74,%ebx
{
80103a49:	83 ec 10             	sub    $0x10,%esp
  acquire(&ptable.lock);
80103a4c:	68 40 1d 11 80       	push   $0x80111d40
80103a51:	e8 8a 0e 00 00       	call   801048e0 <acquire>
80103a56:	83 c4 10             	add    $0x10,%esp
80103a59:	eb 10                	jmp    80103a6b <allocproc+0x2b>
80103a5b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
80103a60:	83 c3 7c             	add    $0x7c,%ebx
80103a63:	81 fb 74 3c 11 80    	cmp    $0x80113c74,%ebx
80103a69:	74 75                	je     80103ae0 <allocproc+0xa0>
    if(p->state == UNUSED)
80103a6b:	8b 43 0c             	mov    0xc(%ebx),%eax
80103a6e:	85 c0                	test   %eax,%eax
80103a70:	75 ee                	jne    80103a60 <allocproc+0x20>
  release(&ptable.lock);
  return 0;

found:
  p->state = EMBRYO;
  p->pid = nextpid++;
80103a72:	a1 04 a0 10 80       	mov    0x8010a004,%eax

  release(&ptable.lock);
80103a77:	83 ec 0c             	sub    $0xc,%esp
  p->state = EMBRYO;
80103a7a:	c7 43 0c 01 00 00 00 	movl   $0x1,0xc(%ebx)
  p->pid = nextpid++;
80103a81:	89 43 10             	mov    %eax,0x10(%ebx)
80103a84:	8d 50 01             	lea    0x1(%eax),%edx
  release(&ptable.lock);
80103a87:	68 40 1d 11 80       	push   $0x80111d40
  p->pid = nextpid++;
80103a8c:	89 15 04 a0 10 80    	mov    %edx,0x8010a004
  release(&ptable.lock);
80103a92:	e8 e9 0d 00 00       	call   80104880 <release>

  // Allocate kernel stack.
  if((p->kstack = kalloc()) == 0){
80103a97:	e8 f4 ed ff ff       	call   80102890 <kalloc>
80103a9c:	83 c4 10             	add    $0x10,%esp
80103a9f:	89 43 08             	mov    %eax,0x8(%ebx)
80103aa2:	85 c0                	test   %eax,%eax
80103aa4:	74 53                	je     80103af9 <allocproc+0xb9>
    return 0;
  }
  sp = p->kstack + KSTACKSIZE;

  // Leave room for trap frame.
  sp -= sizeof *p->tf;
80103aa6:	8d 90 b4 0f 00 00    	lea    0xfb4(%eax),%edx
  sp -= 4;
  *(uint*)sp = (uint)trapret;

  sp -= sizeof *p->context;
  p->context = (struct context*)sp;
  memset(p->context, 0, sizeof *p->context);
80103aac:	83 ec 04             	sub    $0x4,%esp
  sp -= sizeof *p->context;
80103aaf:	05 9c 0f 00 00       	add    $0xf9c,%eax
  sp -= sizeof *p->tf;
80103ab4:	89 53 18             	mov    %edx,0x18(%ebx)
  *(uint*)sp = (uint)trapret;
80103ab7:	c7 40 14 c2 5b 10 80 	movl   $0x80105bc2,0x14(%eax)
  p->context = (struct context*)sp;
80103abe:	89 43 1c             	mov    %eax,0x1c(%ebx)
  memset(p->context, 0, sizeof *p->context);
80103ac1:	6a 14                	push   $0x14
80103ac3:	6a 00                	push   $0x0
80103ac5:	50                   	push   %eax
80103ac6:	e8 35 0f 00 00       	call   80104a00 <memset>
  p->context->eip = (uint)forkret;
80103acb:	8b 43 1c             	mov    0x1c(%ebx),%eax

  return p;
80103ace:	83 c4 10             	add    $0x10,%esp
  p->context->eip = (uint)forkret;
80103ad1:	c7 40 10 10 3b 10 80 	movl   $0x80103b10,0x10(%eax)
}
80103ad8:	89 d8                	mov    %ebx,%eax
80103ada:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80103add:	c9                   	leave
80103ade:	c3                   	ret
80103adf:	90                   	nop
  release(&ptable.lock);
80103ae0:	83 ec 0c             	sub    $0xc,%esp
  return 0;
80103ae3:	31 db                	xor    %ebx,%ebx
  release(&ptable.lock);
80103ae5:	68 40 1d 11 80       	push   $0x80111d40
80103aea:	e8 91 0d 00 00       	call   80104880 <release>
  return 0;
80103aef:	83 c4 10             	add    $0x10,%esp
}
80103af2:	89 d8                	mov    %ebx,%eax
80103af4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80103af7:	c9                   	leave
80103af8:	c3                   	ret
    p->state = UNUSED;
80103af9:	c7 43 0c 00 00 00 00 	movl   $0x0,0xc(%ebx)
  return 0;
80103b00:	31 db                	xor    %ebx,%ebx
80103b02:	eb ee                	jmp    80103af2 <allocproc+0xb2>
80103b04:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80103b08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103b0f:	00 

80103b10 <forkret>:

// A fork child's very first scheduling by scheduler()
// will swtch here.  "Return" to user space.
void
forkret(void)
{
80103b10:	55                   	push   %ebp
80103b11:	89 e5                	mov    %esp,%ebp
80103b13:	83 ec 14             	sub    $0x14,%esp
  static int first = 1;
  // Still holding ptable.lock from scheduler.
  release(&ptable.lock);
80103b16:	68 40 1d 11 80       	push   $0x80111d40
80103b1b:	e8 60 0d 00 00       	call   80104880 <release>

  if (first) {
80103b20:	a1 00 a0 10 80       	mov    0x8010a000,%eax
80103b25:	83 c4 10             	add    $0x10,%esp
80103b28:	85 c0                	test   %eax,%eax
80103b2a:	75 04                	jne    80103b30 <forkret+0x20>
    iinit(ROOTDEV);
    initlog(ROOTDEV);
  }

  // Return to "caller", actually trapret (see allocproc).
}
80103b2c:	c9                   	leave
80103b2d:	c3                   	ret
80103b2e:	66 90                	xchg   %ax,%ax
    first = 0;
80103b30:	c7 05 00 a0 10 80 00 	movl   $0x0,0x8010a000
80103b37:	00 00 00 
    iinit(ROOTDEV);
80103b3a:	83 ec 0c             	sub    $0xc,%esp
80103b3d:	6a 01                	push   $0x1
80103b3f:	e8 9c db ff ff       	call   801016e0 <iinit>
    initlog(ROOTDEV);
80103b44:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
80103b4b:	e8 e0 f3 ff ff       	call   80102f30 <initlog>
}
80103b50:	83 c4 10             	add    $0x10,%esp
80103b53:	c9                   	leave
80103b54:	c3                   	ret
80103b55:	8d 76 00             	lea    0x0(%esi),%esi
80103b58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103b5f:	00 

80103b60 <pinit>:
{
80103b60:	55                   	push   %ebp
80103b61:	89 e5                	mov    %esp,%ebp
80103b63:	83 ec 10             	sub    $0x10,%esp
  initlock(&ptable.lock, "ptable");
80103b66:	68 9a 77 10 80       	push   $0x8010779a
80103b6b:	68 40 1d 11 80       	push   $0x80111d40
80103b70:	e8 4b 0b 00 00       	call   801046c0 <initlock>
}
80103b75:	83 c4 10             	add    $0x10,%esp
80103b78:	c9                   	leave
80103b79:	c3                   	ret
80103b7a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80103b80 <mycpu>:
{
80103b80:	55                   	push   %ebp
80103b81:	89 e5                	mov    %esp,%ebp
80103b83:	56                   	push   %esi
80103b84:	53                   	push   %ebx
  asm volatile("pushfl; popl %0" : "=r" (eflags));
80103b85:	9c                   	pushf
80103b86:	58                   	pop    %eax
  if(readeflags()&FL_IF)
80103b87:	f6 c4 02             	test   $0x2,%ah
80103b8a:	75 65                	jne    80103bf1 <mycpu+0x71>
  apicid = lapicid();
80103b8c:	e8 6f ef ff ff       	call   80102b00 <lapicid>
  for (i = 0; i < ncpu; ++i) {
80103b91:	8b 1d a4 17 11 80    	mov    0x801117a4,%ebx
  apicid = lapicid();
80103b97:	89 c6                	mov    %eax,%esi
  for (i = 0; i < ncpu; ++i) {
80103b99:	85 db                	test   %ebx,%ebx
80103b9b:	7e 47                	jle    80103be4 <mycpu+0x64>
80103b9d:	31 d2                	xor    %edx,%edx
80103b9f:	eb 26                	jmp    80103bc7 <mycpu+0x47>
80103ba1:	eb 1d                	jmp    80103bc0 <mycpu+0x40>
80103ba3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80103ba8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103baf:	00 
80103bb0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103bb7:	00 
80103bb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103bbf:	00 
80103bc0:	83 c2 01             	add    $0x1,%edx
80103bc3:	39 da                	cmp    %ebx,%edx
80103bc5:	74 1d                	je     80103be4 <mycpu+0x64>
    if (cpus[i].apicid == apicid)
80103bc7:	69 c2 b0 00 00 00    	imul   $0xb0,%edx,%eax
80103bcd:	0f b6 88 c0 17 11 80 	movzbl -0x7feee840(%eax),%ecx
80103bd4:	39 f1                	cmp    %esi,%ecx
80103bd6:	75 e8                	jne    80103bc0 <mycpu+0x40>
}
80103bd8:	8d 65 f8             	lea    -0x8(%ebp),%esp
      return &cpus[i];
80103bdb:	05 c0 17 11 80       	add    $0x801117c0,%eax
}
80103be0:	5b                   	pop    %ebx
80103be1:	5e                   	pop    %esi
80103be2:	5d                   	pop    %ebp
80103be3:	c3                   	ret
  panic("unknown apicid\n");
80103be4:	83 ec 0c             	sub    $0xc,%esp
80103be7:	68 a1 77 10 80       	push   $0x801077a1
80103bec:	e8 af c7 ff ff       	call   801003a0 <panic>
    panic("mycpu called with interrupts enabled\n");
80103bf1:	83 ec 0c             	sub    $0xc,%esp
80103bf4:	68 e0 7a 10 80       	push   $0x80107ae0
80103bf9:	e8 a2 c7 ff ff       	call   801003a0 <panic>
80103bfe:	66 90                	xchg   %ax,%ax

80103c00 <cpuid>:
cpuid() {
80103c00:	55                   	push   %ebp
80103c01:	89 e5                	mov    %esp,%ebp
80103c03:	83 ec 08             	sub    $0x8,%esp
  return mycpu()-cpus;
80103c06:	e8 75 ff ff ff       	call   80103b80 <mycpu>
}
80103c0b:	c9                   	leave
  return mycpu()-cpus;
80103c0c:	2d c0 17 11 80       	sub    $0x801117c0,%eax
80103c11:	c1 f8 04             	sar    $0x4,%eax
80103c14:	69 c0 a3 8b 2e ba    	imul   $0xba2e8ba3,%eax,%eax
}
80103c1a:	c3                   	ret
80103c1b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80103c20 <myproc>:
myproc(void) {
80103c20:	55                   	push   %ebp
80103c21:	89 e5                	mov    %esp,%ebp
80103c23:	53                   	push   %ebx
80103c24:	83 ec 04             	sub    $0x4,%esp
  pushcli();
80103c27:	e8 54 0b 00 00       	call   80104780 <pushcli>
  c = mycpu();
80103c2c:	e8 4f ff ff ff       	call   80103b80 <mycpu>
  p = c->proc;
80103c31:	8b 98 ac 00 00 00    	mov    0xac(%eax),%ebx
  popcli();
80103c37:	e8 94 0b 00 00       	call   801047d0 <popcli>
}
80103c3c:	89 d8                	mov    %ebx,%eax
80103c3e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80103c41:	c9                   	leave
80103c42:	c3                   	ret
80103c43:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80103c48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103c4f:	00 

80103c50 <userinit>:
{
80103c50:	55                   	push   %ebp
80103c51:	89 e5                	mov    %esp,%ebp
80103c53:	53                   	push   %ebx
80103c54:	83 ec 04             	sub    $0x4,%esp
  p = allocproc();
80103c57:	e8 e4 fd ff ff       	call   80103a40 <allocproc>
80103c5c:	89 c3                	mov    %eax,%ebx
  initproc = p;
80103c5e:	a3 74 3c 11 80       	mov    %eax,0x80113c74
  if((p->pgdir = setupkvm()) == 0)
80103c63:	e8 98 35 00 00       	call   80107200 <setupkvm>
80103c68:	89 43 04             	mov    %eax,0x4(%ebx)
80103c6b:	85 c0                	test   %eax,%eax
80103c6d:	0f 84 bd 00 00 00    	je     80103d30 <userinit+0xe0>
  inituvm(p->pgdir, _binary_initcode_start, (int)_binary_initcode_size);
80103c73:	83 ec 04             	sub    $0x4,%esp
80103c76:	68 2c 00 00 00       	push   $0x2c
80103c7b:	68 60 a4 10 80       	push   $0x8010a460
80103c80:	50                   	push   %eax
80103c81:	e8 5a 32 00 00       	call   80106ee0 <inituvm>
  memset(p->tf, 0, sizeof(*p->tf));
80103c86:	83 c4 0c             	add    $0xc,%esp
  p->sz = PGSIZE;
80103c89:	c7 03 00 10 00 00    	movl   $0x1000,(%ebx)
  memset(p->tf, 0, sizeof(*p->tf));
80103c8f:	6a 4c                	push   $0x4c
80103c91:	6a 00                	push   $0x0
80103c93:	ff 73 18             	push   0x18(%ebx)
80103c96:	e8 65 0d 00 00       	call   80104a00 <memset>
  p->tf->cs = (SEG_UCODE << 3) | DPL_USER;
80103c9b:	8b 43 18             	mov    0x18(%ebx),%eax
80103c9e:	ba 1b 00 00 00       	mov    $0x1b,%edx
  safestrcpy(p->name, "initcode", sizeof(p->name));
80103ca3:	83 c4 0c             	add    $0xc,%esp
  p->tf->ds = (SEG_UDATA << 3) | DPL_USER;
80103ca6:	b9 23 00 00 00       	mov    $0x23,%ecx
  p->tf->cs = (SEG_UCODE << 3) | DPL_USER;
80103cab:	66 89 50 3c          	mov    %dx,0x3c(%eax)
  p->tf->ds = (SEG_UDATA << 3) | DPL_USER;
80103caf:	8b 43 18             	mov    0x18(%ebx),%eax
80103cb2:	66 89 48 2c          	mov    %cx,0x2c(%eax)
  p->tf->es = p->tf->ds;
80103cb6:	8b 43 18             	mov    0x18(%ebx),%eax
80103cb9:	0f b7 50 2c          	movzwl 0x2c(%eax),%edx
80103cbd:	66 89 50 28          	mov    %dx,0x28(%eax)
  p->tf->ss = p->tf->ds;
80103cc1:	8b 43 18             	mov    0x18(%ebx),%eax
80103cc4:	0f b7 50 2c          	movzwl 0x2c(%eax),%edx
80103cc8:	66 89 50 48          	mov    %dx,0x48(%eax)
  p->tf->eflags = FL_IF;
80103ccc:	8b 43 18             	mov    0x18(%ebx),%eax
80103ccf:	c7 40 40 00 02 00 00 	movl   $0x200,0x40(%eax)
  p->tf->esp = PGSIZE;
80103cd6:	8b 43 18             	mov    0x18(%ebx),%eax
80103cd9:	c7 40 44 00 10 00 00 	movl   $0x1000,0x44(%eax)
  p->tf->eip = 0;  // beginning of initcode.S
80103ce0:	8b 43 18             	mov    0x18(%ebx),%eax
80103ce3:	c7 40 38 00 00 00 00 	movl   $0x0,0x38(%eax)
  safestrcpy(p->name, "initcode", sizeof(p->name));
80103cea:	8d 43 6c             	lea    0x6c(%ebx),%eax
80103ced:	6a 10                	push   $0x10
80103cef:	68 ca 77 10 80       	push   $0x801077ca
80103cf4:	50                   	push   %eax
80103cf5:	e8 b6 0e 00 00       	call   80104bb0 <safestrcpy>
  p->cwd = namei("/");
80103cfa:	c7 04 24 d3 77 10 80 	movl   $0x801077d3,(%esp)
80103d01:	e8 7a e5 ff ff       	call   80102280 <namei>
80103d06:	89 43 68             	mov    %eax,0x68(%ebx)
  acquire(&ptable.lock);
80103d09:	c7 04 24 40 1d 11 80 	movl   $0x80111d40,(%esp)
80103d10:	e8 cb 0b 00 00       	call   801048e0 <acquire>
  p->state = RUNNABLE;
80103d15:	c7 43 0c 03 00 00 00 	movl   $0x3,0xc(%ebx)
  release(&ptable.lock);
80103d1c:	c7 04 24 40 1d 11 80 	movl   $0x80111d40,(%esp)
80103d23:	e8 58 0b 00 00       	call   80104880 <release>
}
80103d28:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80103d2b:	83 c4 10             	add    $0x10,%esp
80103d2e:	c9                   	leave
80103d2f:	c3                   	ret
    panic("userinit: out of memory?");
80103d30:	83 ec 0c             	sub    $0xc,%esp
80103d33:	68 b1 77 10 80       	push   $0x801077b1
80103d38:	e8 63 c6 ff ff       	call   801003a0 <panic>
80103d3d:	8d 76 00             	lea    0x0(%esi),%esi

80103d40 <growproc>:
{
80103d40:	55                   	push   %ebp
80103d41:	89 e5                	mov    %esp,%ebp
80103d43:	53                   	push   %ebx
80103d44:	83 ec 04             	sub    $0x4,%esp
  pushcli();
80103d47:	e8 34 0a 00 00       	call   80104780 <pushcli>
  c = mycpu();
80103d4c:	e8 2f fe ff ff       	call   80103b80 <mycpu>
  p = c->proc;
80103d51:	8b 98 ac 00 00 00    	mov    0xac(%eax),%ebx
  popcli();
80103d57:	e8 74 0a 00 00       	call   801047d0 <popcli>
  if(n > 0){
80103d5c:	8b 55 08             	mov    0x8(%ebp),%edx
  sz = curproc->sz;
80103d5f:	8b 03                	mov    (%ebx),%eax
  if(n > 0){
80103d61:	85 d2                	test   %edx,%edx
80103d63:	7e 3b                	jle    80103da0 <growproc+0x60>
    if(sz + n > KERNBASE)
80103d65:	8b 55 08             	mov    0x8(%ebp),%edx
80103d68:	01 c2                	add    %eax,%edx
80103d6a:	81 fa 00 00 00 80    	cmp    $0x80000000,%edx
80103d70:	77 4e                	ja     80103dc0 <growproc+0x80>
    if((sz = allocuvm(curproc->pgdir, sz, sz + n)) == 0)
80103d72:	83 ec 04             	sub    $0x4,%esp
80103d75:	52                   	push   %edx
80103d76:	50                   	push   %eax
80103d77:	ff 73 04             	push   0x4(%ebx)
80103d7a:	e8 b1 32 00 00       	call   80107030 <allocuvm>
80103d7f:	83 c4 10             	add    $0x10,%esp
80103d82:	85 c0                	test   %eax,%eax
80103d84:	74 3a                	je     80103dc0 <growproc+0x80>
  switchuvm(curproc);
80103d86:	83 ec 0c             	sub    $0xc,%esp
  curproc->sz = sz;
80103d89:	89 03                	mov    %eax,(%ebx)
  switchuvm(curproc);
80103d8b:	53                   	push   %ebx
80103d8c:	e8 3f 30 00 00       	call   80106dd0 <switchuvm>
  return 0;
80103d91:	83 c4 10             	add    $0x10,%esp
80103d94:	31 c0                	xor    %eax,%eax
}
80103d96:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80103d99:	c9                   	leave
80103d9a:	c3                   	ret
80103d9b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  } else if(n < 0){
80103da0:	74 e4                	je     80103d86 <growproc+0x46>
    if((sz = deallocuvm(curproc->pgdir, sz, sz + n)) == 0)
80103da2:	8b 55 08             	mov    0x8(%ebp),%edx
80103da5:	83 ec 04             	sub    $0x4,%esp
80103da8:	01 c2                	add    %eax,%edx
80103daa:	52                   	push   %edx
80103dab:	50                   	push   %eax
80103dac:	ff 73 04             	push   0x4(%ebx)
80103daf:	e8 9c 33 00 00       	call   80107150 <deallocuvm>
80103db4:	83 c4 10             	add    $0x10,%esp
80103db7:	85 c0                	test   %eax,%eax
80103db9:	75 cb                	jne    80103d86 <growproc+0x46>
80103dbb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      return -1;
80103dc0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80103dc5:	eb cf                	jmp    80103d96 <growproc+0x56>
80103dc7:	90                   	nop
80103dc8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103dcf:	00 

80103dd0 <fork>:
{
80103dd0:	55                   	push   %ebp
80103dd1:	89 e5                	mov    %esp,%ebp
80103dd3:	57                   	push   %edi
80103dd4:	56                   	push   %esi
80103dd5:	53                   	push   %ebx
80103dd6:	83 ec 1c             	sub    $0x1c,%esp
  pushcli();
80103dd9:	e8 a2 09 00 00       	call   80104780 <pushcli>
  c = mycpu();
80103dde:	e8 9d fd ff ff       	call   80103b80 <mycpu>
  p = c->proc;
80103de3:	8b 98 ac 00 00 00    	mov    0xac(%eax),%ebx
  popcli();
80103de9:	e8 e2 09 00 00       	call   801047d0 <popcli>
  if((np = allocproc()) == 0){
80103dee:	e8 4d fc ff ff       	call   80103a40 <allocproc>
80103df3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80103df6:	85 c0                	test   %eax,%eax
80103df8:	0f 84 d6 00 00 00    	je     80103ed4 <fork+0x104>
  if((np->pgdir = copyuvm(curproc->pgdir, curproc->sz)) == 0){
80103dfe:	83 ec 08             	sub    $0x8,%esp
80103e01:	ff 33                	push   (%ebx)
80103e03:	89 c7                	mov    %eax,%edi
80103e05:	ff 73 04             	push   0x4(%ebx)
80103e08:	e8 e3 34 00 00       	call   801072f0 <copyuvm>
80103e0d:	83 c4 10             	add    $0x10,%esp
80103e10:	89 47 04             	mov    %eax,0x4(%edi)
80103e13:	85 c0                	test   %eax,%eax
80103e15:	0f 84 9a 00 00 00    	je     80103eb5 <fork+0xe5>
  np->sz = curproc->sz;
80103e1b:	8b 03                	mov    (%ebx),%eax
80103e1d:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
80103e20:	89 01                	mov    %eax,(%ecx)
  *np->tf = *curproc->tf;
80103e22:	8b 79 18             	mov    0x18(%ecx),%edi
  np->parent = curproc;
80103e25:	89 c8                	mov    %ecx,%eax
80103e27:	89 59 14             	mov    %ebx,0x14(%ecx)
  *np->tf = *curproc->tf;
80103e2a:	b9 13 00 00 00       	mov    $0x13,%ecx
80103e2f:	8b 73 18             	mov    0x18(%ebx),%esi
80103e32:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  for(i = 0; i < NOFILE; i++)
80103e34:	31 f6                	xor    %esi,%esi
  np->tf->eax = 0;
80103e36:	8b 40 18             	mov    0x18(%eax),%eax
80103e39:	c7 40 1c 00 00 00 00 	movl   $0x0,0x1c(%eax)
    if(curproc->ofile[i])
80103e40:	8b 44 b3 28          	mov    0x28(%ebx,%esi,4),%eax
80103e44:	85 c0                	test   %eax,%eax
80103e46:	74 13                	je     80103e5b <fork+0x8b>
      np->ofile[i] = filedup(curproc->ofile[i]);
80103e48:	83 ec 0c             	sub    $0xc,%esp
80103e4b:	50                   	push   %eax
80103e4c:	e8 df d0 ff ff       	call   80100f30 <filedup>
80103e51:	8b 55 e4             	mov    -0x1c(%ebp),%edx
80103e54:	83 c4 10             	add    $0x10,%esp
80103e57:	89 44 b2 28          	mov    %eax,0x28(%edx,%esi,4)
  for(i = 0; i < NOFILE; i++)
80103e5b:	83 c6 01             	add    $0x1,%esi
80103e5e:	83 fe 10             	cmp    $0x10,%esi
80103e61:	75 dd                	jne    80103e40 <fork+0x70>
  np->cwd = idup(curproc->cwd);
80103e63:	83 ec 0c             	sub    $0xc,%esp
80103e66:	ff 73 68             	push   0x68(%ebx)
  safestrcpy(np->name, curproc->name, sizeof(curproc->name));
80103e69:	83 c3 6c             	add    $0x6c,%ebx
  np->cwd = idup(curproc->cwd);
80103e6c:	e8 9f da ff ff       	call   80101910 <idup>
80103e71:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  safestrcpy(np->name, curproc->name, sizeof(curproc->name));
80103e74:	83 c4 0c             	add    $0xc,%esp
  np->cwd = idup(curproc->cwd);
80103e77:	89 47 68             	mov    %eax,0x68(%edi)
  safestrcpy(np->name, curproc->name, sizeof(curproc->name));
80103e7a:	8d 47 6c             	lea    0x6c(%edi),%eax
80103e7d:	6a 10                	push   $0x10
80103e7f:	53                   	push   %ebx
80103e80:	50                   	push   %eax
80103e81:	e8 2a 0d 00 00       	call   80104bb0 <safestrcpy>
  pid = np->pid;
80103e86:	8b 5f 10             	mov    0x10(%edi),%ebx
  acquire(&ptable.lock);
80103e89:	c7 04 24 40 1d 11 80 	movl   $0x80111d40,(%esp)
80103e90:	e8 4b 0a 00 00       	call   801048e0 <acquire>
  np->state = RUNNABLE;
80103e95:	c7 47 0c 03 00 00 00 	movl   $0x3,0xc(%edi)
  release(&ptable.lock);
80103e9c:	c7 04 24 40 1d 11 80 	movl   $0x80111d40,(%esp)
80103ea3:	e8 d8 09 00 00       	call   80104880 <release>
  return pid;
80103ea8:	83 c4 10             	add    $0x10,%esp
}
80103eab:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103eae:	89 d8                	mov    %ebx,%eax
80103eb0:	5b                   	pop    %ebx
80103eb1:	5e                   	pop    %esi
80103eb2:	5f                   	pop    %edi
80103eb3:	5d                   	pop    %ebp
80103eb4:	c3                   	ret
    kfree(np->kstack);
80103eb5:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
80103eb8:	83 ec 0c             	sub    $0xc,%esp
80103ebb:	ff 73 08             	push   0x8(%ebx)
80103ebe:	e8 fd e7 ff ff       	call   801026c0 <kfree>
    np->kstack = 0;
80103ec3:	c7 43 08 00 00 00 00 	movl   $0x0,0x8(%ebx)
    return -1;
80103eca:	83 c4 10             	add    $0x10,%esp
    np->state = UNUSED;
80103ecd:	c7 43 0c 00 00 00 00 	movl   $0x0,0xc(%ebx)
    return -1;
80103ed4:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
80103ed9:	eb d0                	jmp    80103eab <fork+0xdb>
80103edb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80103ee0 <scheduler>:
{
80103ee0:	55                   	push   %ebp
80103ee1:	89 e5                	mov    %esp,%ebp
80103ee3:	57                   	push   %edi
80103ee4:	56                   	push   %esi
80103ee5:	53                   	push   %ebx
80103ee6:	83 ec 0c             	sub    $0xc,%esp
  struct cpu *c = mycpu();
80103ee9:	e8 92 fc ff ff       	call   80103b80 <mycpu>
  c->proc = 0;
80103eee:	c7 80 ac 00 00 00 00 	movl   $0x0,0xac(%eax)
80103ef5:	00 00 00 
  struct cpu *c = mycpu();
80103ef8:	89 c6                	mov    %eax,%esi
  c->proc = 0;
80103efa:	8d 78 04             	lea    0x4(%eax),%edi
80103efd:	8d 76 00             	lea    0x0(%esi),%esi
  asm volatile("sti");
80103f00:	fb                   	sti
    acquire(&ptable.lock);
80103f01:	83 ec 0c             	sub    $0xc,%esp
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
80103f04:	bb 74 1d 11 80       	mov    $0x80111d74,%ebx
    acquire(&ptable.lock);
80103f09:	68 40 1d 11 80       	push   $0x80111d40
80103f0e:	e8 cd 09 00 00       	call   801048e0 <acquire>
80103f13:	83 c4 10             	add    $0x10,%esp
80103f16:	66 90                	xchg   %ax,%ax
80103f18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103f1f:	00 
      if(p->state != RUNNABLE)
80103f20:	83 7b 0c 03          	cmpl   $0x3,0xc(%ebx)
80103f24:	75 33                	jne    80103f59 <scheduler+0x79>
      switchuvm(p);
80103f26:	83 ec 0c             	sub    $0xc,%esp
      c->proc = p;
80103f29:	89 9e ac 00 00 00    	mov    %ebx,0xac(%esi)
      switchuvm(p);
80103f2f:	53                   	push   %ebx
80103f30:	e8 9b 2e 00 00       	call   80106dd0 <switchuvm>
      swtch(&(c->scheduler), p->context);
80103f35:	58                   	pop    %eax
80103f36:	5a                   	pop    %edx
80103f37:	ff 73 1c             	push   0x1c(%ebx)
80103f3a:	57                   	push   %edi
      p->state = RUNNING;
80103f3b:	c7 43 0c 04 00 00 00 	movl   $0x4,0xc(%ebx)
      swtch(&(c->scheduler), p->context);
80103f42:	e8 d4 0c 00 00       	call   80104c1b <swtch>
      switchkvm();
80103f47:	e8 74 2e 00 00       	call   80106dc0 <switchkvm>
      c->proc = 0;
80103f4c:	83 c4 10             	add    $0x10,%esp
80103f4f:	c7 86 ac 00 00 00 00 	movl   $0x0,0xac(%esi)
80103f56:	00 00 00 
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
80103f59:	83 c3 7c             	add    $0x7c,%ebx
80103f5c:	81 fb 74 3c 11 80    	cmp    $0x80113c74,%ebx
80103f62:	75 bc                	jne    80103f20 <scheduler+0x40>
    release(&ptable.lock);
80103f64:	83 ec 0c             	sub    $0xc,%esp
80103f67:	68 40 1d 11 80       	push   $0x80111d40
80103f6c:	e8 0f 09 00 00       	call   80104880 <release>
    sti();
80103f71:	83 c4 10             	add    $0x10,%esp
80103f74:	eb 8a                	jmp    80103f00 <scheduler+0x20>
80103f76:	66 90                	xchg   %ax,%ax
80103f78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103f7f:	00 

80103f80 <sched>:
{
80103f80:	55                   	push   %ebp
80103f81:	89 e5                	mov    %esp,%ebp
80103f83:	56                   	push   %esi
80103f84:	53                   	push   %ebx
  pushcli();
80103f85:	e8 f6 07 00 00       	call   80104780 <pushcli>
  c = mycpu();
80103f8a:	e8 f1 fb ff ff       	call   80103b80 <mycpu>
  p = c->proc;
80103f8f:	8b 98 ac 00 00 00    	mov    0xac(%eax),%ebx
  popcli();
80103f95:	e8 36 08 00 00       	call   801047d0 <popcli>
  if(!holding(&ptable.lock))
80103f9a:	83 ec 0c             	sub    $0xc,%esp
80103f9d:	68 40 1d 11 80       	push   $0x80111d40
80103fa2:	e8 89 08 00 00       	call   80104830 <holding>
80103fa7:	83 c4 10             	add    $0x10,%esp
80103faa:	85 c0                	test   %eax,%eax
80103fac:	74 4f                	je     80103ffd <sched+0x7d>
  if(mycpu()->ncli != 1)
80103fae:	e8 cd fb ff ff       	call   80103b80 <mycpu>
80103fb3:	83 b8 a4 00 00 00 01 	cmpl   $0x1,0xa4(%eax)
80103fba:	75 68                	jne    80104024 <sched+0xa4>
  if(p->state == RUNNING)
80103fbc:	83 7b 0c 04          	cmpl   $0x4,0xc(%ebx)
80103fc0:	74 55                	je     80104017 <sched+0x97>
  asm volatile("pushfl; popl %0" : "=r" (eflags));
80103fc2:	9c                   	pushf
80103fc3:	58                   	pop    %eax
  if(readeflags()&FL_IF)
80103fc4:	f6 c4 02             	test   $0x2,%ah
80103fc7:	75 41                	jne    8010400a <sched+0x8a>
  intena = mycpu()->intena;
80103fc9:	e8 b2 fb ff ff       	call   80103b80 <mycpu>
  swtch(&p->context, mycpu()->scheduler);
80103fce:	83 c3 1c             	add    $0x1c,%ebx
  intena = mycpu()->intena;
80103fd1:	8b b0 a8 00 00 00    	mov    0xa8(%eax),%esi
  swtch(&p->context, mycpu()->scheduler);
80103fd7:	e8 a4 fb ff ff       	call   80103b80 <mycpu>
80103fdc:	83 ec 08             	sub    $0x8,%esp
80103fdf:	ff 70 04             	push   0x4(%eax)
80103fe2:	53                   	push   %ebx
80103fe3:	e8 33 0c 00 00       	call   80104c1b <swtch>
  mycpu()->intena = intena;
80103fe8:	e8 93 fb ff ff       	call   80103b80 <mycpu>
}
80103fed:	83 c4 10             	add    $0x10,%esp
  mycpu()->intena = intena;
80103ff0:	89 b0 a8 00 00 00    	mov    %esi,0xa8(%eax)
}
80103ff6:	8d 65 f8             	lea    -0x8(%ebp),%esp
80103ff9:	5b                   	pop    %ebx
80103ffa:	5e                   	pop    %esi
80103ffb:	5d                   	pop    %ebp
80103ffc:	c3                   	ret
    panic("sched ptable.lock");
80103ffd:	83 ec 0c             	sub    $0xc,%esp
80104000:	68 d5 77 10 80       	push   $0x801077d5
80104005:	e8 96 c3 ff ff       	call   801003a0 <panic>
    panic("sched interruptible");
8010400a:	83 ec 0c             	sub    $0xc,%esp
8010400d:	68 01 78 10 80       	push   $0x80107801
80104012:	e8 89 c3 ff ff       	call   801003a0 <panic>
    panic("sched running");
80104017:	83 ec 0c             	sub    $0xc,%esp
8010401a:	68 f3 77 10 80       	push   $0x801077f3
8010401f:	e8 7c c3 ff ff       	call   801003a0 <panic>
    panic("sched locks");
80104024:	83 ec 0c             	sub    $0xc,%esp
80104027:	68 e7 77 10 80       	push   $0x801077e7
8010402c:	e8 6f c3 ff ff       	call   801003a0 <panic>
80104031:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80104038:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010403f:	00 

80104040 <exit>:
{
80104040:	55                   	push   %ebp
80104041:	89 e5                	mov    %esp,%ebp
80104043:	57                   	push   %edi
80104044:	56                   	push   %esi
80104045:	53                   	push   %ebx
80104046:	83 ec 0c             	sub    $0xc,%esp
  struct proc *curproc = myproc();
80104049:	e8 d2 fb ff ff       	call   80103c20 <myproc>
  if(curproc == initproc)
8010404e:	39 05 74 3c 11 80    	cmp    %eax,0x80113c74
80104054:	0f 84 0d 01 00 00    	je     80104167 <exit+0x127>
8010405a:	89 c3                	mov    %eax,%ebx
8010405c:	8d 70 28             	lea    0x28(%eax),%esi
8010405f:	8d 78 68             	lea    0x68(%eax),%edi
80104062:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80104068:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010406f:	00 
    if(curproc->ofile[fd]){
80104070:	8b 06                	mov    (%esi),%eax
80104072:	85 c0                	test   %eax,%eax
80104074:	74 12                	je     80104088 <exit+0x48>
      fileclose(curproc->ofile[fd]);
80104076:	83 ec 0c             	sub    $0xc,%esp
80104079:	50                   	push   %eax
8010407a:	e8 01 cf ff ff       	call   80100f80 <fileclose>
      curproc->ofile[fd] = 0;
8010407f:	c7 06 00 00 00 00    	movl   $0x0,(%esi)
80104085:	83 c4 10             	add    $0x10,%esp
  for(fd = 0; fd < NOFILE; fd++){
80104088:	83 c6 04             	add    $0x4,%esi
8010408b:	39 f7                	cmp    %esi,%edi
8010408d:	75 e1                	jne    80104070 <exit+0x30>
  begin_op();
8010408f:	e8 4c ef ff ff       	call   80102fe0 <begin_op>
  iput(curproc->cwd);
80104094:	83 ec 0c             	sub    $0xc,%esp
80104097:	ff 73 68             	push   0x68(%ebx)
8010409a:	e8 f1 d9 ff ff       	call   80101a90 <iput>
  end_op();
8010409f:	e8 ac ef ff ff       	call   80103050 <end_op>
  curproc->cwd = 0;
801040a4:	c7 43 68 00 00 00 00 	movl   $0x0,0x68(%ebx)
  acquire(&ptable.lock);
801040ab:	c7 04 24 40 1d 11 80 	movl   $0x80111d40,(%esp)
801040b2:	e8 29 08 00 00       	call   801048e0 <acquire>
  wakeup1(curproc->parent);
801040b7:	8b 53 14             	mov    0x14(%ebx),%edx
801040ba:	83 c4 10             	add    $0x10,%esp
static void
wakeup1(void *chan)
{
  struct proc *p;

  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
801040bd:	b8 74 1d 11 80       	mov    $0x80111d74,%eax
801040c2:	eb 16                	jmp    801040da <exit+0x9a>
801040c4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
801040c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801040cf:	00 
801040d0:	83 c0 7c             	add    $0x7c,%eax
801040d3:	3d 74 3c 11 80       	cmp    $0x80113c74,%eax
801040d8:	74 1c                	je     801040f6 <exit+0xb6>
    if(p->state == SLEEPING && p->chan == chan)
801040da:	83 78 0c 02          	cmpl   $0x2,0xc(%eax)
801040de:	75 f0                	jne    801040d0 <exit+0x90>
801040e0:	3b 50 20             	cmp    0x20(%eax),%edx
801040e3:	75 eb                	jne    801040d0 <exit+0x90>
      p->state = RUNNABLE;
801040e5:	c7 40 0c 03 00 00 00 	movl   $0x3,0xc(%eax)
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
801040ec:	83 c0 7c             	add    $0x7c,%eax
801040ef:	3d 74 3c 11 80       	cmp    $0x80113c74,%eax
801040f4:	75 e4                	jne    801040da <exit+0x9a>
      p->parent = initproc;
801040f6:	8b 0d 74 3c 11 80    	mov    0x80113c74,%ecx
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
801040fc:	ba 74 1d 11 80       	mov    $0x80111d74,%edx
80104101:	eb 18                	jmp    8010411b <exit+0xdb>
80104103:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80104108:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010410f:	00 
80104110:	83 c2 7c             	add    $0x7c,%edx
80104113:	81 fa 74 3c 11 80    	cmp    $0x80113c74,%edx
80104119:	74 33                	je     8010414e <exit+0x10e>
    if(p->parent == curproc){
8010411b:	39 5a 14             	cmp    %ebx,0x14(%edx)
8010411e:	75 f0                	jne    80104110 <exit+0xd0>
      p->parent = initproc;
80104120:	89 4a 14             	mov    %ecx,0x14(%edx)
      if(p->state == ZOMBIE)
80104123:	83 7a 0c 05          	cmpl   $0x5,0xc(%edx)
80104127:	75 e7                	jne    80104110 <exit+0xd0>
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
80104129:	b8 74 1d 11 80       	mov    $0x80111d74,%eax
8010412e:	eb 0a                	jmp    8010413a <exit+0xfa>
80104130:	83 c0 7c             	add    $0x7c,%eax
80104133:	3d 74 3c 11 80       	cmp    $0x80113c74,%eax
80104138:	74 d6                	je     80104110 <exit+0xd0>
    if(p->state == SLEEPING && p->chan == chan)
8010413a:	83 78 0c 02          	cmpl   $0x2,0xc(%eax)
8010413e:	75 f0                	jne    80104130 <exit+0xf0>
80104140:	3b 48 20             	cmp    0x20(%eax),%ecx
80104143:	75 eb                	jne    80104130 <exit+0xf0>
      p->state = RUNNABLE;
80104145:	c7 40 0c 03 00 00 00 	movl   $0x3,0xc(%eax)
8010414c:	eb e2                	jmp    80104130 <exit+0xf0>
  curproc->state = ZOMBIE;
8010414e:	c7 43 0c 05 00 00 00 	movl   $0x5,0xc(%ebx)
  sched();
80104155:	e8 26 fe ff ff       	call   80103f80 <sched>
  panic("zombie exit");
8010415a:	83 ec 0c             	sub    $0xc,%esp
8010415d:	68 22 78 10 80       	push   $0x80107822
80104162:	e8 39 c2 ff ff       	call   801003a0 <panic>
    panic("init exiting");
80104167:	83 ec 0c             	sub    $0xc,%esp
8010416a:	68 15 78 10 80       	push   $0x80107815
8010416f:	e8 2c c2 ff ff       	call   801003a0 <panic>
80104174:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80104178:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010417f:	00 

80104180 <wait>:
{
80104180:	55                   	push   %ebp
80104181:	89 e5                	mov    %esp,%ebp
80104183:	56                   	push   %esi
80104184:	53                   	push   %ebx
  pushcli();
80104185:	e8 f6 05 00 00       	call   80104780 <pushcli>
  c = mycpu();
8010418a:	e8 f1 f9 ff ff       	call   80103b80 <mycpu>
  p = c->proc;
8010418f:	8b b0 ac 00 00 00    	mov    0xac(%eax),%esi
  popcli();
80104195:	e8 36 06 00 00       	call   801047d0 <popcli>
  acquire(&ptable.lock);
8010419a:	83 ec 0c             	sub    $0xc,%esp
8010419d:	68 40 1d 11 80       	push   $0x80111d40
801041a2:	e8 39 07 00 00       	call   801048e0 <acquire>
801041a7:	83 c4 10             	add    $0x10,%esp
    havekids = 0;
801041aa:	31 c0                	xor    %eax,%eax
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
801041ac:	bb 74 1d 11 80       	mov    $0x80111d74,%ebx
801041b1:	eb 18                	jmp    801041cb <wait+0x4b>
801041b3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
801041b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801041bf:	00 
801041c0:	83 c3 7c             	add    $0x7c,%ebx
801041c3:	81 fb 74 3c 11 80    	cmp    $0x80113c74,%ebx
801041c9:	74 1b                	je     801041e6 <wait+0x66>
      if(p->parent != curproc)
801041cb:	39 73 14             	cmp    %esi,0x14(%ebx)
801041ce:	75 f0                	jne    801041c0 <wait+0x40>
      if(p->state == ZOMBIE){
801041d0:	83 7b 0c 05          	cmpl   $0x5,0xc(%ebx)
801041d4:	74 62                	je     80104238 <wait+0xb8>
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
801041d6:	83 c3 7c             	add    $0x7c,%ebx
      havekids = 1;
801041d9:	b8 01 00 00 00       	mov    $0x1,%eax
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
801041de:	81 fb 74 3c 11 80    	cmp    $0x80113c74,%ebx
801041e4:	75 e5                	jne    801041cb <wait+0x4b>
    if(!havekids || curproc->killed){
801041e6:	85 c0                	test   %eax,%eax
801041e8:	0f 84 a0 00 00 00    	je     8010428e <wait+0x10e>
801041ee:	8b 46 24             	mov    0x24(%esi),%eax
801041f1:	85 c0                	test   %eax,%eax
801041f3:	0f 85 95 00 00 00    	jne    8010428e <wait+0x10e>
  pushcli();
801041f9:	e8 82 05 00 00       	call   80104780 <pushcli>
  c = mycpu();
801041fe:	e8 7d f9 ff ff       	call   80103b80 <mycpu>
  p = c->proc;
80104203:	8b 98 ac 00 00 00    	mov    0xac(%eax),%ebx
  popcli();
80104209:	e8 c2 05 00 00       	call   801047d0 <popcli>
  if(p == 0)
8010420e:	85 db                	test   %ebx,%ebx
80104210:	0f 84 8f 00 00 00    	je     801042a5 <wait+0x125>
  p->chan = chan;
80104216:	89 73 20             	mov    %esi,0x20(%ebx)
  p->state = SLEEPING;
80104219:	c7 43 0c 02 00 00 00 	movl   $0x2,0xc(%ebx)
  sched();
80104220:	e8 5b fd ff ff       	call   80103f80 <sched>
  p->chan = 0;
80104225:	c7 43 20 00 00 00 00 	movl   $0x0,0x20(%ebx)
}
8010422c:	e9 79 ff ff ff       	jmp    801041aa <wait+0x2a>
80104231:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        kfree(p->kstack);
80104238:	83 ec 0c             	sub    $0xc,%esp
        pid = p->pid;
8010423b:	8b 73 10             	mov    0x10(%ebx),%esi
        kfree(p->kstack);
8010423e:	ff 73 08             	push   0x8(%ebx)
80104241:	e8 7a e4 ff ff       	call   801026c0 <kfree>
        p->kstack = 0;
80104246:	c7 43 08 00 00 00 00 	movl   $0x0,0x8(%ebx)
        freevm(p->pgdir);
8010424d:	5a                   	pop    %edx
8010424e:	ff 73 04             	push   0x4(%ebx)
80104251:	e8 2a 2f 00 00       	call   80107180 <freevm>
        p->pid = 0;
80104256:	c7 43 10 00 00 00 00 	movl   $0x0,0x10(%ebx)
        p->parent = 0;
8010425d:	c7 43 14 00 00 00 00 	movl   $0x0,0x14(%ebx)
        p->name[0] = 0;
80104264:	c6 43 6c 00          	movb   $0x0,0x6c(%ebx)
        p->killed = 0;
80104268:	c7 43 24 00 00 00 00 	movl   $0x0,0x24(%ebx)
        p->state = UNUSED;
8010426f:	c7 43 0c 00 00 00 00 	movl   $0x0,0xc(%ebx)
        release(&ptable.lock);
80104276:	c7 04 24 40 1d 11 80 	movl   $0x80111d40,(%esp)
8010427d:	e8 fe 05 00 00       	call   80104880 <release>
        return pid;
80104282:	83 c4 10             	add    $0x10,%esp
}
80104285:	8d 65 f8             	lea    -0x8(%ebp),%esp
80104288:	89 f0                	mov    %esi,%eax
8010428a:	5b                   	pop    %ebx
8010428b:	5e                   	pop    %esi
8010428c:	5d                   	pop    %ebp
8010428d:	c3                   	ret
      release(&ptable.lock);
8010428e:	83 ec 0c             	sub    $0xc,%esp
      return -1;
80104291:	be ff ff ff ff       	mov    $0xffffffff,%esi
      release(&ptable.lock);
80104296:	68 40 1d 11 80       	push   $0x80111d40
8010429b:	e8 e0 05 00 00       	call   80104880 <release>
      return -1;
801042a0:	83 c4 10             	add    $0x10,%esp
801042a3:	eb e0                	jmp    80104285 <wait+0x105>
    panic("sleep");
801042a5:	83 ec 0c             	sub    $0xc,%esp
801042a8:	68 2e 78 10 80       	push   $0x8010782e
801042ad:	e8 ee c0 ff ff       	call   801003a0 <panic>
801042b2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
801042b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801042bf:	00 

801042c0 <yield>:
{
801042c0:	55                   	push   %ebp
801042c1:	89 e5                	mov    %esp,%ebp
801042c3:	53                   	push   %ebx
801042c4:	83 ec 10             	sub    $0x10,%esp
  acquire(&ptable.lock);  //DOC: yieldlock
801042c7:	68 40 1d 11 80       	push   $0x80111d40
801042cc:	e8 0f 06 00 00       	call   801048e0 <acquire>
  pushcli();
801042d1:	e8 aa 04 00 00       	call   80104780 <pushcli>
  c = mycpu();
801042d6:	e8 a5 f8 ff ff       	call   80103b80 <mycpu>
  p = c->proc;
801042db:	8b 98 ac 00 00 00    	mov    0xac(%eax),%ebx
  popcli();
801042e1:	e8 ea 04 00 00       	call   801047d0 <popcli>
  myproc()->state = RUNNABLE;
801042e6:	c7 43 0c 03 00 00 00 	movl   $0x3,0xc(%ebx)
  sched();
801042ed:	e8 8e fc ff ff       	call   80103f80 <sched>
  release(&ptable.lock);
801042f2:	c7 04 24 40 1d 11 80 	movl   $0x80111d40,(%esp)
801042f9:	e8 82 05 00 00       	call   80104880 <release>
}
801042fe:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104301:	83 c4 10             	add    $0x10,%esp
80104304:	c9                   	leave
80104305:	c3                   	ret
80104306:	66 90                	xchg   %ax,%ax
80104308:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010430f:	00 

80104310 <sleep>:
{
80104310:	55                   	push   %ebp
80104311:	89 e5                	mov    %esp,%ebp
80104313:	57                   	push   %edi
80104314:	56                   	push   %esi
80104315:	53                   	push   %ebx
80104316:	83 ec 0c             	sub    $0xc,%esp
80104319:	8b 7d 08             	mov    0x8(%ebp),%edi
8010431c:	8b 75 0c             	mov    0xc(%ebp),%esi
  pushcli();
8010431f:	e8 5c 04 00 00       	call   80104780 <pushcli>
  c = mycpu();
80104324:	e8 57 f8 ff ff       	call   80103b80 <mycpu>
  p = c->proc;
80104329:	8b 98 ac 00 00 00    	mov    0xac(%eax),%ebx
  popcli();
8010432f:	e8 9c 04 00 00       	call   801047d0 <popcli>
  if(p == 0)
80104334:	85 db                	test   %ebx,%ebx
80104336:	0f 84 87 00 00 00    	je     801043c3 <sleep+0xb3>
  if(lk == 0)
8010433c:	85 f6                	test   %esi,%esi
8010433e:	74 76                	je     801043b6 <sleep+0xa6>
  if(lk != &ptable.lock){  //DOC: sleeplock0
80104340:	81 fe 40 1d 11 80    	cmp    $0x80111d40,%esi
80104346:	74 50                	je     80104398 <sleep+0x88>
    acquire(&ptable.lock);  //DOC: sleeplock1
80104348:	83 ec 0c             	sub    $0xc,%esp
8010434b:	68 40 1d 11 80       	push   $0x80111d40
80104350:	e8 8b 05 00 00       	call   801048e0 <acquire>
    release(lk);
80104355:	89 34 24             	mov    %esi,(%esp)
80104358:	e8 23 05 00 00       	call   80104880 <release>
  p->chan = chan;
8010435d:	89 7b 20             	mov    %edi,0x20(%ebx)
  p->state = SLEEPING;
80104360:	c7 43 0c 02 00 00 00 	movl   $0x2,0xc(%ebx)
  sched();
80104367:	e8 14 fc ff ff       	call   80103f80 <sched>
  p->chan = 0;
8010436c:	c7 43 20 00 00 00 00 	movl   $0x0,0x20(%ebx)
    release(&ptable.lock);
80104373:	c7 04 24 40 1d 11 80 	movl   $0x80111d40,(%esp)
8010437a:	e8 01 05 00 00       	call   80104880 <release>
    acquire(lk);
8010437f:	83 c4 10             	add    $0x10,%esp
80104382:	89 75 08             	mov    %esi,0x8(%ebp)
}
80104385:	8d 65 f4             	lea    -0xc(%ebp),%esp
80104388:	5b                   	pop    %ebx
80104389:	5e                   	pop    %esi
8010438a:	5f                   	pop    %edi
8010438b:	5d                   	pop    %ebp
    acquire(lk);
8010438c:	e9 4f 05 00 00       	jmp    801048e0 <acquire>
80104391:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  p->chan = chan;
80104398:	89 7b 20             	mov    %edi,0x20(%ebx)
  p->state = SLEEPING;
8010439b:	c7 43 0c 02 00 00 00 	movl   $0x2,0xc(%ebx)
  sched();
801043a2:	e8 d9 fb ff ff       	call   80103f80 <sched>
  p->chan = 0;
801043a7:	c7 43 20 00 00 00 00 	movl   $0x0,0x20(%ebx)
}
801043ae:	8d 65 f4             	lea    -0xc(%ebp),%esp
801043b1:	5b                   	pop    %ebx
801043b2:	5e                   	pop    %esi
801043b3:	5f                   	pop    %edi
801043b4:	5d                   	pop    %ebp
801043b5:	c3                   	ret
    panic("sleep without lk");
801043b6:	83 ec 0c             	sub    $0xc,%esp
801043b9:	68 34 78 10 80       	push   $0x80107834
801043be:	e8 dd bf ff ff       	call   801003a0 <panic>
    panic("sleep");
801043c3:	83 ec 0c             	sub    $0xc,%esp
801043c6:	68 2e 78 10 80       	push   $0x8010782e
801043cb:	e8 d0 bf ff ff       	call   801003a0 <panic>

801043d0 <wakeup>:
}

// Wake up all processes sleeping on chan.
void
wakeup(void *chan)
{
801043d0:	55                   	push   %ebp
801043d1:	89 e5                	mov    %esp,%ebp
801043d3:	53                   	push   %ebx
801043d4:	83 ec 10             	sub    $0x10,%esp
801043d7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquire(&ptable.lock);
801043da:	68 40 1d 11 80       	push   $0x80111d40
801043df:	e8 fc 04 00 00       	call   801048e0 <acquire>
801043e4:	83 c4 10             	add    $0x10,%esp
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
801043e7:	b8 74 1d 11 80       	mov    $0x80111d74,%eax
801043ec:	eb 0c                	jmp    801043fa <wakeup+0x2a>
801043ee:	66 90                	xchg   %ax,%ax
801043f0:	83 c0 7c             	add    $0x7c,%eax
801043f3:	3d 74 3c 11 80       	cmp    $0x80113c74,%eax
801043f8:	74 1c                	je     80104416 <wakeup+0x46>
    if(p->state == SLEEPING && p->chan == chan)
801043fa:	83 78 0c 02          	cmpl   $0x2,0xc(%eax)
801043fe:	75 f0                	jne    801043f0 <wakeup+0x20>
80104400:	3b 58 20             	cmp    0x20(%eax),%ebx
80104403:	75 eb                	jne    801043f0 <wakeup+0x20>
      p->state = RUNNABLE;
80104405:	c7 40 0c 03 00 00 00 	movl   $0x3,0xc(%eax)
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
8010440c:	83 c0 7c             	add    $0x7c,%eax
8010440f:	3d 74 3c 11 80       	cmp    $0x80113c74,%eax
80104414:	75 e4                	jne    801043fa <wakeup+0x2a>
  wakeup1(chan);
  release(&ptable.lock);
80104416:	c7 45 08 40 1d 11 80 	movl   $0x80111d40,0x8(%ebp)
}
8010441d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104420:	c9                   	leave
  release(&ptable.lock);
80104421:	e9 5a 04 00 00       	jmp    80104880 <release>
80104426:	66 90                	xchg   %ax,%ax
80104428:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010442f:	00 

80104430 <kill>:
// Kill the process with the given pid.
// Process won't exit until it returns
// to user space (see trap in trap.c).
int
kill(int pid)
{
80104430:	55                   	push   %ebp
80104431:	89 e5                	mov    %esp,%ebp
80104433:	53                   	push   %ebx
80104434:	83 ec 10             	sub    $0x10,%esp
80104437:	8b 5d 08             	mov    0x8(%ebp),%ebx
  struct proc *p;

  acquire(&ptable.lock);
8010443a:	68 40 1d 11 80       	push   $0x80111d40
8010443f:	e8 9c 04 00 00       	call   801048e0 <acquire>
80104444:	83 c4 10             	add    $0x10,%esp
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
80104447:	b8 74 1d 11 80       	mov    $0x80111d74,%eax
8010444c:	eb 0c                	jmp    8010445a <kill+0x2a>
8010444e:	66 90                	xchg   %ax,%ax
80104450:	83 c0 7c             	add    $0x7c,%eax
80104453:	3d 74 3c 11 80       	cmp    $0x80113c74,%eax
80104458:	74 36                	je     80104490 <kill+0x60>
    if(p->pid == pid){
8010445a:	39 58 10             	cmp    %ebx,0x10(%eax)
8010445d:	75 f1                	jne    80104450 <kill+0x20>
      p->killed = 1;
8010445f:	c7 40 24 01 00 00 00 	movl   $0x1,0x24(%eax)
      // Wake process from sleep if necessary.
      if(p->state == SLEEPING)
80104466:	83 78 0c 02          	cmpl   $0x2,0xc(%eax)
8010446a:	75 07                	jne    80104473 <kill+0x43>
        p->state = RUNNABLE;
8010446c:	c7 40 0c 03 00 00 00 	movl   $0x3,0xc(%eax)
      release(&ptable.lock);
80104473:	83 ec 0c             	sub    $0xc,%esp
80104476:	68 40 1d 11 80       	push   $0x80111d40
8010447b:	e8 00 04 00 00       	call   80104880 <release>
      return 0;
    }
  }
  release(&ptable.lock);
  return -1;
}
80104480:	8b 5d fc             	mov    -0x4(%ebp),%ebx
      return 0;
80104483:	83 c4 10             	add    $0x10,%esp
80104486:	31 c0                	xor    %eax,%eax
}
80104488:	c9                   	leave
80104489:	c3                   	ret
8010448a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  release(&ptable.lock);
80104490:	83 ec 0c             	sub    $0xc,%esp
80104493:	68 40 1d 11 80       	push   $0x80111d40
80104498:	e8 e3 03 00 00       	call   80104880 <release>
}
8010449d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  return -1;
801044a0:	83 c4 10             	add    $0x10,%esp
801044a3:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
801044a8:	c9                   	leave
801044a9:	c3                   	ret
801044aa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

801044b0 <procdump>:
// Print a process listing to console.  For debugging.
// Runs when user types ^P on console.
// No lock to avoid wedging a stuck machine further.
void
procdump(void)
{
801044b0:	55                   	push   %ebp
801044b1:	89 e5                	mov    %esp,%ebp
801044b3:	57                   	push   %edi
801044b4:	56                   	push   %esi
      state = states[p->state];
    else
      state = "???";
    cprintf("%d %s %s", p->pid, state, p->name);
    if(p->state == SLEEPING){
      getcallerpcs((uint*)p->context->ebp+2, pc);
801044b5:	8d 75 c0             	lea    -0x40(%ebp),%esi
{
801044b8:	53                   	push   %ebx
801044b9:	bb e0 1d 11 80       	mov    $0x80111de0,%ebx
801044be:	83 ec 3c             	sub    $0x3c,%esp
801044c1:	eb 24                	jmp    801044e7 <procdump+0x37>
801044c3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      for(i=0; i<10 && pc[i] != 0; i++)
        cprintf(" %p", pc[i]);
    }
    cprintf("\n");
801044c8:	83 ec 0c             	sub    $0xc,%esp
801044cb:	68 f3 79 10 80       	push   $0x801079f3
801044d0:	e8 fb c1 ff ff       	call   801006d0 <cprintf>
801044d5:	83 c4 10             	add    $0x10,%esp
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
801044d8:	83 c3 7c             	add    $0x7c,%ebx
801044db:	81 fb e0 3c 11 80    	cmp    $0x80113ce0,%ebx
801044e1:	0f 84 89 00 00 00    	je     80104570 <procdump+0xc0>
    if(p->state == UNUSED)
801044e7:	8b 43 a0             	mov    -0x60(%ebx),%eax
801044ea:	85 c0                	test   %eax,%eax
801044ec:	74 ea                	je     801044d8 <procdump+0x28>
      state = "???";
801044ee:	ba 45 78 10 80       	mov    $0x80107845,%edx
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
801044f3:	83 f8 05             	cmp    $0x5,%eax
801044f6:	77 11                	ja     80104509 <procdump+0x59>
801044f8:	8b 14 85 00 7e 10 80 	mov    -0x7fef8200(,%eax,4),%edx
      state = "???";
801044ff:	b8 45 78 10 80       	mov    $0x80107845,%eax
80104504:	85 d2                	test   %edx,%edx
80104506:	0f 44 d0             	cmove  %eax,%edx
    cprintf("%d %s %s", p->pid, state, p->name);
80104509:	53                   	push   %ebx
8010450a:	52                   	push   %edx
8010450b:	ff 73 a4             	push   -0x5c(%ebx)
8010450e:	68 49 78 10 80       	push   $0x80107849
80104513:	e8 b8 c1 ff ff       	call   801006d0 <cprintf>
    if(p->state == SLEEPING){
80104518:	83 c4 10             	add    $0x10,%esp
8010451b:	83 7b a0 02          	cmpl   $0x2,-0x60(%ebx)
8010451f:	75 a7                	jne    801044c8 <procdump+0x18>
      getcallerpcs((uint*)p->context->ebp+2, pc);
80104521:	83 ec 08             	sub    $0x8,%esp
80104524:	89 f7                	mov    %esi,%edi
80104526:	56                   	push   %esi
80104527:	8b 43 b0             	mov    -0x50(%ebx),%eax
8010452a:	8b 40 0c             	mov    0xc(%eax),%eax
8010452d:	83 c0 08             	add    $0x8,%eax
80104530:	50                   	push   %eax
80104531:	e8 aa 01 00 00       	call   801046e0 <getcallerpcs>
      for(i=0; i<10 && pc[i] != 0; i++)
80104536:	83 c4 10             	add    $0x10,%esp
80104539:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80104540:	8b 07                	mov    (%edi),%eax
80104542:	85 c0                	test   %eax,%eax
80104544:	74 82                	je     801044c8 <procdump+0x18>
        cprintf(" %p", pc[i]);
80104546:	83 ec 08             	sub    $0x8,%esp
      for(i=0; i<10 && pc[i] != 0; i++)
80104549:	83 c7 04             	add    $0x4,%edi
        cprintf(" %p", pc[i]);
8010454c:	50                   	push   %eax
8010454d:	68 81 75 10 80       	push   $0x80107581
80104552:	e8 79 c1 ff ff       	call   801006d0 <cprintf>
      for(i=0; i<10 && pc[i] != 0; i++)
80104557:	8d 45 e8             	lea    -0x18(%ebp),%eax
8010455a:	83 c4 10             	add    $0x10,%esp
8010455d:	39 c7                	cmp    %eax,%edi
8010455f:	75 df                	jne    80104540 <procdump+0x90>
80104561:	e9 62 ff ff ff       	jmp    801044c8 <procdump+0x18>
80104566:	66 90                	xchg   %ax,%ax
80104568:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010456f:	00 
  }
80104570:	8d 65 f4             	lea    -0xc(%ebp),%esp
80104573:	5b                   	pop    %ebx
80104574:	5e                   	pop    %esi
80104575:	5f                   	pop    %edi
80104576:	5d                   	pop    %ebp
80104577:	c3                   	ret
80104578:	66 90                	xchg   %ax,%ax
8010457a:	66 90                	xchg   %ax,%ax
8010457c:	66 90                	xchg   %ax,%ax
8010457e:	66 90                	xchg   %ax,%ax

80104580 <initsleeplock>:
#include "spinlock.h"
#include "sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
80104580:	55                   	push   %ebp
80104581:	89 e5                	mov    %esp,%ebp
80104583:	53                   	push   %ebx
80104584:	83 ec 0c             	sub    $0xc,%esp
80104587:	8b 5d 08             	mov    0x8(%ebp),%ebx
  initlock(&lk->lk, "sleep lock");
8010458a:	68 7c 78 10 80       	push   $0x8010787c
8010458f:	8d 43 04             	lea    0x4(%ebx),%eax
80104592:	50                   	push   %eax
80104593:	e8 28 01 00 00       	call   801046c0 <initlock>
  lk->name = name;
80104598:	8b 45 0c             	mov    0xc(%ebp),%eax
  lk->locked = 0;
8010459b:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  lk->pid = 0;
}
801045a1:	83 c4 10             	add    $0x10,%esp
  lk->pid = 0;
801045a4:	c7 43 3c 00 00 00 00 	movl   $0x0,0x3c(%ebx)
  lk->name = name;
801045ab:	89 43 38             	mov    %eax,0x38(%ebx)
}
801045ae:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801045b1:	c9                   	leave
801045b2:	c3                   	ret
801045b3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
801045b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801045bf:	00 

801045c0 <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
801045c0:	55                   	push   %ebp
801045c1:	89 e5                	mov    %esp,%ebp
801045c3:	56                   	push   %esi
801045c4:	53                   	push   %ebx
801045c5:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquire(&lk->lk);
801045c8:	8d 73 04             	lea    0x4(%ebx),%esi
801045cb:	83 ec 0c             	sub    $0xc,%esp
801045ce:	56                   	push   %esi
801045cf:	e8 0c 03 00 00       	call   801048e0 <acquire>
  while (lk->locked) {
801045d4:	8b 13                	mov    (%ebx),%edx
801045d6:	83 c4 10             	add    $0x10,%esp
801045d9:	85 d2                	test   %edx,%edx
801045db:	74 16                	je     801045f3 <acquiresleep+0x33>
801045dd:	8d 76 00             	lea    0x0(%esi),%esi
    sleep(lk, &lk->lk);
801045e0:	83 ec 08             	sub    $0x8,%esp
801045e3:	56                   	push   %esi
801045e4:	53                   	push   %ebx
801045e5:	e8 26 fd ff ff       	call   80104310 <sleep>
  while (lk->locked) {
801045ea:	8b 03                	mov    (%ebx),%eax
801045ec:	83 c4 10             	add    $0x10,%esp
801045ef:	85 c0                	test   %eax,%eax
801045f1:	75 ed                	jne    801045e0 <acquiresleep+0x20>
  }
  lk->locked = 1;
801045f3:	c7 03 01 00 00 00    	movl   $0x1,(%ebx)
  lk->pid = myproc()->pid;
801045f9:	e8 22 f6 ff ff       	call   80103c20 <myproc>
801045fe:	8b 40 10             	mov    0x10(%eax),%eax
80104601:	89 43 3c             	mov    %eax,0x3c(%ebx)
  release(&lk->lk);
80104604:	89 75 08             	mov    %esi,0x8(%ebp)
}
80104607:	8d 65 f8             	lea    -0x8(%ebp),%esp
8010460a:	5b                   	pop    %ebx
8010460b:	5e                   	pop    %esi
8010460c:	5d                   	pop    %ebp
  release(&lk->lk);
8010460d:	e9 6e 02 00 00       	jmp    80104880 <release>
80104612:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80104618:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010461f:	00 

80104620 <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
80104620:	55                   	push   %ebp
80104621:	89 e5                	mov    %esp,%ebp
80104623:	56                   	push   %esi
80104624:	53                   	push   %ebx
80104625:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquire(&lk->lk);
80104628:	8d 73 04             	lea    0x4(%ebx),%esi
8010462b:	83 ec 0c             	sub    $0xc,%esp
8010462e:	56                   	push   %esi
8010462f:	e8 ac 02 00 00       	call   801048e0 <acquire>
  lk->locked = 0;
80104634:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  lk->pid = 0;
8010463a:	c7 43 3c 00 00 00 00 	movl   $0x0,0x3c(%ebx)
  wakeup(lk);
80104641:	89 1c 24             	mov    %ebx,(%esp)
80104644:	e8 87 fd ff ff       	call   801043d0 <wakeup>
  release(&lk->lk);
80104649:	83 c4 10             	add    $0x10,%esp
8010464c:	89 75 08             	mov    %esi,0x8(%ebp)
}
8010464f:	8d 65 f8             	lea    -0x8(%ebp),%esp
80104652:	5b                   	pop    %ebx
80104653:	5e                   	pop    %esi
80104654:	5d                   	pop    %ebp
  release(&lk->lk);
80104655:	e9 26 02 00 00       	jmp    80104880 <release>
8010465a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80104660 <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
80104660:	55                   	push   %ebp
80104661:	89 e5                	mov    %esp,%ebp
80104663:	57                   	push   %edi
80104664:	31 ff                	xor    %edi,%edi
80104666:	56                   	push   %esi
80104667:	53                   	push   %ebx
80104668:	83 ec 18             	sub    $0x18,%esp
8010466b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  int r;
  
  acquire(&lk->lk);
8010466e:	8d 73 04             	lea    0x4(%ebx),%esi
80104671:	56                   	push   %esi
80104672:	e8 69 02 00 00       	call   801048e0 <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
80104677:	8b 03                	mov    (%ebx),%eax
80104679:	83 c4 10             	add    $0x10,%esp
8010467c:	85 c0                	test   %eax,%eax
8010467e:	75 18                	jne    80104698 <holdingsleep+0x38>
  release(&lk->lk);
80104680:	83 ec 0c             	sub    $0xc,%esp
80104683:	56                   	push   %esi
80104684:	e8 f7 01 00 00       	call   80104880 <release>
  return r;
}
80104689:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010468c:	89 f8                	mov    %edi,%eax
8010468e:	5b                   	pop    %ebx
8010468f:	5e                   	pop    %esi
80104690:	5f                   	pop    %edi
80104691:	5d                   	pop    %ebp
80104692:	c3                   	ret
80104693:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  r = lk->locked && (lk->pid == myproc()->pid);
80104698:	8b 5b 3c             	mov    0x3c(%ebx),%ebx
8010469b:	e8 80 f5 ff ff       	call   80103c20 <myproc>
801046a0:	39 58 10             	cmp    %ebx,0x10(%eax)
801046a3:	0f 94 c0             	sete   %al
801046a6:	0f b6 c0             	movzbl %al,%eax
801046a9:	89 c7                	mov    %eax,%edi
801046ab:	eb d3                	jmp    80104680 <holdingsleep+0x20>
801046ad:	66 90                	xchg   %ax,%ax
801046af:	66 90                	xchg   %ax,%ax
801046b1:	66 90                	xchg   %ax,%ax
801046b3:	66 90                	xchg   %ax,%ax
801046b5:	66 90                	xchg   %ax,%ax
801046b7:	66 90                	xchg   %ax,%ax
801046b9:	66 90                	xchg   %ax,%ax
801046bb:	66 90                	xchg   %ax,%ax
801046bd:	66 90                	xchg   %ax,%ax
801046bf:	90                   	nop

801046c0 <initlock>:
#include "proc.h"
#include "spinlock.h"

void
initlock(struct spinlock *lk, char *name)
{
801046c0:	55                   	push   %ebp
801046c1:	89 e5                	mov    %esp,%ebp
801046c3:	8b 45 08             	mov    0x8(%ebp),%eax
  lk->name = name;
801046c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  lk->locked = 0;
801046c9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  lk->name = name;
801046cf:	89 50 04             	mov    %edx,0x4(%eax)
  lk->cpu = 0;
801046d2:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
}
801046d9:	5d                   	pop    %ebp
801046da:	c3                   	ret
801046db:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

801046e0 <getcallerpcs>:
}

// Record the current call stack in pcs[] by following the %ebp chain.
void
getcallerpcs(void *v, uint pcs[])
{
801046e0:	55                   	push   %ebp
  uint *ebp;
  int i;

  ebp = (uint*)v - 2;
  for(i = 0; i < 10; i++){
801046e1:	31 d2                	xor    %edx,%edx
{
801046e3:	89 e5                	mov    %esp,%ebp
801046e5:	53                   	push   %ebx
  ebp = (uint*)v - 2;
801046e6:	8b 45 08             	mov    0x8(%ebp),%eax
{
801046e9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  ebp = (uint*)v - 2;
801046ec:	83 e8 08             	sub    $0x8,%eax
  for(i = 0; i < 10; i++){
801046ef:	90                   	nop
801046f0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801046f7:	00 
801046f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801046ff:	00 
    if(ebp == 0 || ebp < (uint*)KERNBASE || ebp == (uint*)0xffffffff)
80104700:	8d 98 00 00 00 80    	lea    -0x80000000(%eax),%ebx
80104706:	81 fb fe ff ff 7f    	cmp    $0x7ffffffe,%ebx
8010470c:	77 1a                	ja     80104728 <getcallerpcs+0x48>
      break;
    pcs[i] = ebp[1];     // saved %eip
8010470e:	8b 58 04             	mov    0x4(%eax),%ebx
80104711:	89 1c 91             	mov    %ebx,(%ecx,%edx,4)
  for(i = 0; i < 10; i++){
80104714:	83 c2 01             	add    $0x1,%edx
    ebp = (uint*)ebp[0]; // saved %ebp
80104717:	8b 00                	mov    (%eax),%eax
  for(i = 0; i < 10; i++){
80104719:	83 fa 0a             	cmp    $0xa,%edx
8010471c:	75 e2                	jne    80104700 <getcallerpcs+0x20>
  }
  for(; i < 10; i++)
    pcs[i] = 0;
}
8010471e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104721:	c9                   	leave
80104722:	c3                   	ret
80104723:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  for(; i < 10; i++)
80104728:	8d 04 91             	lea    (%ecx,%edx,4),%eax
8010472b:	83 c1 28             	add    $0x28,%ecx
8010472e:	89 ca                	mov    %ecx,%edx
80104730:	29 c2                	sub    %eax,%edx
80104732:	83 e2 04             	and    $0x4,%edx
80104735:	74 29                	je     80104760 <getcallerpcs+0x80>
    pcs[i] = 0;
80104737:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  for(; i < 10; i++)
8010473d:	83 c0 04             	add    $0x4,%eax
80104740:	39 c8                	cmp    %ecx,%eax
80104742:	74 da                	je     8010471e <getcallerpcs+0x3e>
80104744:	eb 1a                	jmp    80104760 <getcallerpcs+0x80>
80104746:	66 90                	xchg   %ax,%ax
80104748:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010474f:	00 
80104750:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104757:	00 
80104758:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010475f:	00 
    pcs[i] = 0;
80104760:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  for(; i < 10; i++)
80104766:	83 c0 08             	add    $0x8,%eax
    pcs[i] = 0;
80104769:	c7 40 fc 00 00 00 00 	movl   $0x0,-0x4(%eax)
  for(; i < 10; i++)
80104770:	39 c8                	cmp    %ecx,%eax
80104772:	75 ec                	jne    80104760 <getcallerpcs+0x80>
80104774:	eb a8                	jmp    8010471e <getcallerpcs+0x3e>
80104776:	66 90                	xchg   %ax,%ax
80104778:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010477f:	00 

80104780 <pushcli>:
// it takes two popcli to undo two pushcli.  Also, if interrupts
// are off, then pushcli, popcli leaves them off.

void
pushcli(void)
{
80104780:	55                   	push   %ebp
80104781:	89 e5                	mov    %esp,%ebp
80104783:	53                   	push   %ebx
80104784:	83 ec 04             	sub    $0x4,%esp
80104787:	9c                   	pushf
80104788:	5b                   	pop    %ebx
  asm volatile("cli");
80104789:	fa                   	cli
  int eflags;

  eflags = readeflags();
  cli();
  if(mycpu()->ncli == 0)
8010478a:	e8 f1 f3 ff ff       	call   80103b80 <mycpu>
8010478f:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
80104795:	85 c0                	test   %eax,%eax
80104797:	74 17                	je     801047b0 <pushcli+0x30>
    mycpu()->intena = eflags & FL_IF;
  mycpu()->ncli += 1;
80104799:	e8 e2 f3 ff ff       	call   80103b80 <mycpu>
8010479e:	83 80 a4 00 00 00 01 	addl   $0x1,0xa4(%eax)
}
801047a5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801047a8:	c9                   	leave
801047a9:	c3                   	ret
801047aa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    mycpu()->intena = eflags & FL_IF;
801047b0:	e8 cb f3 ff ff       	call   80103b80 <mycpu>
801047b5:	81 e3 00 02 00 00    	and    $0x200,%ebx
801047bb:	89 98 a8 00 00 00    	mov    %ebx,0xa8(%eax)
801047c1:	eb d6                	jmp    80104799 <pushcli+0x19>
801047c3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
801047c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801047cf:	00 

801047d0 <popcli>:

void
popcli(void)
{
801047d0:	55                   	push   %ebp
801047d1:	89 e5                	mov    %esp,%ebp
801047d3:	83 ec 08             	sub    $0x8,%esp
  asm volatile("pushfl; popl %0" : "=r" (eflags));
801047d6:	9c                   	pushf
801047d7:	58                   	pop    %eax
  if(readeflags()&FL_IF)
801047d8:	f6 c4 02             	test   $0x2,%ah
801047db:	75 35                	jne    80104812 <popcli+0x42>
    panic("popcli - interruptible");
  if(--mycpu()->ncli < 0)
801047dd:	e8 9e f3 ff ff       	call   80103b80 <mycpu>
801047e2:	83 a8 a4 00 00 00 01 	subl   $0x1,0xa4(%eax)
801047e9:	78 34                	js     8010481f <popcli+0x4f>
    panic("popcli");
  if(mycpu()->ncli == 0 && mycpu()->intena)
801047eb:	e8 90 f3 ff ff       	call   80103b80 <mycpu>
801047f0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
801047f6:	85 d2                	test   %edx,%edx
801047f8:	74 06                	je     80104800 <popcli+0x30>
    sti();
}
801047fa:	c9                   	leave
801047fb:	c3                   	ret
801047fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  if(mycpu()->ncli == 0 && mycpu()->intena)
80104800:	e8 7b f3 ff ff       	call   80103b80 <mycpu>
80104805:	8b 80 a8 00 00 00    	mov    0xa8(%eax),%eax
8010480b:	85 c0                	test   %eax,%eax
8010480d:	74 eb                	je     801047fa <popcli+0x2a>
  asm volatile("sti");
8010480f:	fb                   	sti
}
80104810:	c9                   	leave
80104811:	c3                   	ret
    panic("popcli - interruptible");
80104812:	83 ec 0c             	sub    $0xc,%esp
80104815:	68 87 78 10 80       	push   $0x80107887
8010481a:	e8 81 bb ff ff       	call   801003a0 <panic>
    panic("popcli");
8010481f:	83 ec 0c             	sub    $0xc,%esp
80104822:	68 9e 78 10 80       	push   $0x8010789e
80104827:	e8 74 bb ff ff       	call   801003a0 <panic>
8010482c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80104830 <holding>:
{
80104830:	55                   	push   %ebp
80104831:	89 e5                	mov    %esp,%ebp
80104833:	53                   	push   %ebx
80104834:	31 db                	xor    %ebx,%ebx
80104836:	83 ec 04             	sub    $0x4,%esp
  pushcli();
80104839:	e8 42 ff ff ff       	call   80104780 <pushcli>
  r = lock->locked && lock->cpu == mycpu();
8010483e:	8b 45 08             	mov    0x8(%ebp),%eax
80104841:	8b 10                	mov    (%eax),%edx
80104843:	85 d2                	test   %edx,%edx
80104845:	75 11                	jne    80104858 <holding+0x28>
  popcli();
80104847:	e8 84 ff ff ff       	call   801047d0 <popcli>
}
8010484c:	89 d8                	mov    %ebx,%eax
8010484e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104851:	c9                   	leave
80104852:	c3                   	ret
80104853:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  r = lock->locked && lock->cpu == mycpu();
80104858:	8b 58 08             	mov    0x8(%eax),%ebx
8010485b:	e8 20 f3 ff ff       	call   80103b80 <mycpu>
80104860:	39 c3                	cmp    %eax,%ebx
80104862:	0f 94 c3             	sete   %bl
  popcli();
80104865:	e8 66 ff ff ff       	call   801047d0 <popcli>
  r = lock->locked && lock->cpu == mycpu();
8010486a:	0f b6 db             	movzbl %bl,%ebx
}
8010486d:	89 d8                	mov    %ebx,%eax
8010486f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104872:	c9                   	leave
80104873:	c3                   	ret
80104874:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80104878:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010487f:	00 

80104880 <release>:
{
80104880:	55                   	push   %ebp
80104881:	89 e5                	mov    %esp,%ebp
80104883:	56                   	push   %esi
80104884:	53                   	push   %ebx
80104885:	8b 5d 08             	mov    0x8(%ebp),%ebx
  pushcli();
80104888:	e8 f3 fe ff ff       	call   80104780 <pushcli>
  r = lock->locked && lock->cpu == mycpu();
8010488d:	8b 03                	mov    (%ebx),%eax
8010488f:	85 c0                	test   %eax,%eax
80104891:	75 15                	jne    801048a8 <release+0x28>
  popcli();
80104893:	e8 38 ff ff ff       	call   801047d0 <popcli>
    panic("release");
80104898:	83 ec 0c             	sub    $0xc,%esp
8010489b:	68 a5 78 10 80       	push   $0x801078a5
801048a0:	e8 fb ba ff ff       	call   801003a0 <panic>
801048a5:	8d 76 00             	lea    0x0(%esi),%esi
  r = lock->locked && lock->cpu == mycpu();
801048a8:	8b 73 08             	mov    0x8(%ebx),%esi
801048ab:	e8 d0 f2 ff ff       	call   80103b80 <mycpu>
801048b0:	39 c6                	cmp    %eax,%esi
801048b2:	75 df                	jne    80104893 <release+0x13>
  popcli();
801048b4:	e8 17 ff ff ff       	call   801047d0 <popcli>
  lk->pcs[0] = 0;
801048b9:	c7 43 0c 00 00 00 00 	movl   $0x0,0xc(%ebx)
  lk->cpu = 0;
801048c0:	c7 43 08 00 00 00 00 	movl   $0x0,0x8(%ebx)
  __sync_synchronize();
801048c7:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
  asm volatile("movl $0, %0" : "+m" (lk->locked) : );
801048cc:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
}
801048d2:	8d 65 f8             	lea    -0x8(%ebp),%esp
801048d5:	5b                   	pop    %ebx
801048d6:	5e                   	pop    %esi
801048d7:	5d                   	pop    %ebp
  popcli();
801048d8:	e9 f3 fe ff ff       	jmp    801047d0 <popcli>
801048dd:	8d 76 00             	lea    0x0(%esi),%esi

801048e0 <acquire>:
{
801048e0:	55                   	push   %ebp
801048e1:	89 e5                	mov    %esp,%ebp
801048e3:	56                   	push   %esi
801048e4:	53                   	push   %ebx
  pushcli(); // disable interrupts to avoid deadlock.
801048e5:	e8 96 fe ff ff       	call   80104780 <pushcli>
  if(holding(lk))
801048ea:	8b 5d 08             	mov    0x8(%ebp),%ebx
  pushcli();
801048ed:	e8 8e fe ff ff       	call   80104780 <pushcli>
  r = lock->locked && lock->cpu == mycpu();
801048f2:	8b 03                	mov    (%ebx),%eax
801048f4:	85 c0                	test   %eax,%eax
801048f6:	0f 85 c4 00 00 00    	jne    801049c0 <acquire+0xe0>
  popcli();
801048fc:	e8 cf fe ff ff       	call   801047d0 <popcli>
  asm volatile("lock; xchgl %0, %1" :
80104901:	b8 01 00 00 00       	mov    $0x1,%eax
80104906:	f0 87 03             	lock xchg %eax,(%ebx)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
80104909:	8b 55 08             	mov    0x8(%ebp),%edx
  while(xchg(&lk->locked, 1) != 0)
8010490c:	85 c0                	test   %eax,%eax
8010490e:	74 0c                	je     8010491c <acquire+0x3c>
  asm volatile("lock; xchgl %0, %1" :
80104910:	b8 01 00 00 00       	mov    $0x1,%eax
80104915:	f0 87 02             	lock xchg %eax,(%edx)
80104918:	85 c0                	test   %eax,%eax
8010491a:	75 f4                	jne    80104910 <acquire+0x30>
  __sync_synchronize();
8010491c:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
  lk->cpu = mycpu();
80104921:	8b 5d 08             	mov    0x8(%ebp),%ebx
80104924:	e8 57 f2 ff ff       	call   80103b80 <mycpu>
  ebp = (uint*)v - 2;
80104929:	89 ea                	mov    %ebp,%edx
  lk->cpu = mycpu();
8010492b:	89 43 08             	mov    %eax,0x8(%ebx)
  for(i = 0; i < 10; i++){
8010492e:	31 c0                	xor    %eax,%eax
80104930:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104937:	00 
80104938:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010493f:	00 
    if(ebp == 0 || ebp < (uint*)KERNBASE || ebp == (uint*)0xffffffff)
80104940:	8d 8a 00 00 00 80    	lea    -0x80000000(%edx),%ecx
80104946:	81 f9 fe ff ff 7f    	cmp    $0x7ffffffe,%ecx
8010494c:	77 22                	ja     80104970 <acquire+0x90>
    pcs[i] = ebp[1];     // saved %eip
8010494e:	8b 4a 04             	mov    0x4(%edx),%ecx
80104951:	89 4c 83 0c          	mov    %ecx,0xc(%ebx,%eax,4)
  for(i = 0; i < 10; i++){
80104955:	83 c0 01             	add    $0x1,%eax
    ebp = (uint*)ebp[0]; // saved %ebp
80104958:	8b 12                	mov    (%edx),%edx
  for(i = 0; i < 10; i++){
8010495a:	83 f8 0a             	cmp    $0xa,%eax
8010495d:	75 e1                	jne    80104940 <acquire+0x60>
}
8010495f:	8d 65 f8             	lea    -0x8(%ebp),%esp
80104962:	5b                   	pop    %ebx
80104963:	5e                   	pop    %esi
80104964:	5d                   	pop    %ebp
80104965:	c3                   	ret
80104966:	66 90                	xchg   %ax,%ax
80104968:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010496f:	00 
  for(; i < 10; i++)
80104970:	8d 44 83 0c          	lea    0xc(%ebx,%eax,4),%eax
80104974:	83 c3 34             	add    $0x34,%ebx
80104977:	89 da                	mov    %ebx,%edx
80104979:	29 c2                	sub    %eax,%edx
8010497b:	83 e2 04             	and    $0x4,%edx
8010497e:	74 20                	je     801049a0 <acquire+0xc0>
    pcs[i] = 0;
80104980:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  for(; i < 10; i++)
80104986:	83 c0 04             	add    $0x4,%eax
80104989:	39 d8                	cmp    %ebx,%eax
8010498b:	74 d2                	je     8010495f <acquire+0x7f>
8010498d:	8d 76 00             	lea    0x0(%esi),%esi
80104990:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104997:	00 
80104998:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010499f:	00 
    pcs[i] = 0;
801049a0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  for(; i < 10; i++)
801049a6:	83 c0 08             	add    $0x8,%eax
    pcs[i] = 0;
801049a9:	c7 40 fc 00 00 00 00 	movl   $0x0,-0x4(%eax)
  for(; i < 10; i++)
801049b0:	39 d8                	cmp    %ebx,%eax
801049b2:	75 ec                	jne    801049a0 <acquire+0xc0>
801049b4:	eb a9                	jmp    8010495f <acquire+0x7f>
801049b6:	66 90                	xchg   %ax,%ax
801049b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801049bf:	00 
  r = lock->locked && lock->cpu == mycpu();
801049c0:	8b 73 08             	mov    0x8(%ebx),%esi
801049c3:	e8 b8 f1 ff ff       	call   80103b80 <mycpu>
801049c8:	39 c6                	cmp    %eax,%esi
801049ca:	0f 85 2c ff ff ff    	jne    801048fc <acquire+0x1c>
  popcli();
801049d0:	e8 fb fd ff ff       	call   801047d0 <popcli>
    panic("acquire");
801049d5:	83 ec 0c             	sub    $0xc,%esp
801049d8:	68 ad 78 10 80       	push   $0x801078ad
801049dd:	e8 be b9 ff ff       	call   801003a0 <panic>
801049e2:	66 90                	xchg   %ax,%ax
801049e4:	66 90                	xchg   %ax,%ax
801049e6:	66 90                	xchg   %ax,%ax
801049e8:	66 90                	xchg   %ax,%ax
801049ea:	66 90                	xchg   %ax,%ax
801049ec:	66 90                	xchg   %ax,%ax
801049ee:	66 90                	xchg   %ax,%ax
801049f0:	66 90                	xchg   %ax,%ax
801049f2:	66 90                	xchg   %ax,%ax
801049f4:	66 90                	xchg   %ax,%ax
801049f6:	66 90                	xchg   %ax,%ax
801049f8:	66 90                	xchg   %ax,%ax
801049fa:	66 90                	xchg   %ax,%ax
801049fc:	66 90                	xchg   %ax,%ax
801049fe:	66 90                	xchg   %ax,%ax

80104a00 <memset>:
#include "types.h"
#include "x86.h"

void*
memset(void *dst, int c, uint n)
{
80104a00:	55                   	push   %ebp
80104a01:	89 e5                	mov    %esp,%ebp
80104a03:	57                   	push   %edi
80104a04:	8b 55 08             	mov    0x8(%ebp),%edx
80104a07:	8b 4d 10             	mov    0x10(%ebp),%ecx
  if ((int)dst%4 == 0 && n%4 == 0){
80104a0a:	89 d0                	mov    %edx,%eax
80104a0c:	09 c8                	or     %ecx,%eax
80104a0e:	a8 03                	test   $0x3,%al
80104a10:	75 1e                	jne    80104a30 <memset+0x30>
    c &= 0xFF;
80104a12:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
    stosl(dst, (c<<24)|(c<<16)|(c<<8)|c, n/4);
80104a16:	c1 e9 02             	shr    $0x2,%ecx
  asm volatile("cld; rep stosl" :
80104a19:	89 d7                	mov    %edx,%edi
80104a1b:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
80104a21:	fc                   	cld
80104a22:	f3 ab                	rep stos %eax,%es:(%edi)
  } else
    stosb(dst, c, n);
  return dst;
}
80104a24:	8b 7d fc             	mov    -0x4(%ebp),%edi
80104a27:	89 d0                	mov    %edx,%eax
80104a29:	c9                   	leave
80104a2a:	c3                   	ret
80104a2b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  asm volatile("cld; rep stosb" :
80104a30:	8b 45 0c             	mov    0xc(%ebp),%eax
80104a33:	89 d7                	mov    %edx,%edi
80104a35:	fc                   	cld
80104a36:	f3 aa                	rep stos %al,%es:(%edi)
80104a38:	8b 7d fc             	mov    -0x4(%ebp),%edi
80104a3b:	89 d0                	mov    %edx,%eax
80104a3d:	c9                   	leave
80104a3e:	c3                   	ret
80104a3f:	90                   	nop

80104a40 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint n)
{
80104a40:	55                   	push   %ebp
80104a41:	89 e5                	mov    %esp,%ebp
80104a43:	56                   	push   %esi
80104a44:	8b 75 10             	mov    0x10(%ebp),%esi
80104a47:	8b 45 08             	mov    0x8(%ebp),%eax
80104a4a:	53                   	push   %ebx
80104a4b:	8b 55 0c             	mov    0xc(%ebp),%edx
  const uchar *s1, *s2;

  s1 = v1;
  s2 = v2;
  while(n-- > 0){
80104a4e:	85 f6                	test   %esi,%esi
80104a50:	74 2e                	je     80104a80 <memcmp+0x40>
80104a52:	01 c6                	add    %eax,%esi
80104a54:	eb 14                	jmp    80104a6a <memcmp+0x2a>
80104a56:	66 90                	xchg   %ax,%ax
80104a58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104a5f:	00 
    if(*s1 != *s2)
      return *s1 - *s2;
    s1++, s2++;
80104a60:	83 c0 01             	add    $0x1,%eax
80104a63:	83 c2 01             	add    $0x1,%edx
  while(n-- > 0){
80104a66:	39 f0                	cmp    %esi,%eax
80104a68:	74 16                	je     80104a80 <memcmp+0x40>
    if(*s1 != *s2)
80104a6a:	0f b6 08             	movzbl (%eax),%ecx
80104a6d:	0f b6 1a             	movzbl (%edx),%ebx
80104a70:	38 d9                	cmp    %bl,%cl
80104a72:	74 ec                	je     80104a60 <memcmp+0x20>
      return *s1 - *s2;
80104a74:	0f b6 c1             	movzbl %cl,%eax
80104a77:	29 d8                	sub    %ebx,%eax
  }

  return 0;
}
80104a79:	5b                   	pop    %ebx
80104a7a:	5e                   	pop    %esi
80104a7b:	5d                   	pop    %ebp
80104a7c:	c3                   	ret
80104a7d:	8d 76 00             	lea    0x0(%esi),%esi
80104a80:	5b                   	pop    %ebx
  return 0;
80104a81:	31 c0                	xor    %eax,%eax
}
80104a83:	5e                   	pop    %esi
80104a84:	5d                   	pop    %ebp
80104a85:	c3                   	ret
80104a86:	66 90                	xchg   %ax,%ax
80104a88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104a8f:	00 

80104a90 <memmove>:

void*
memmove(void *dst, const void *src, uint n)
{
80104a90:	55                   	push   %ebp
80104a91:	89 e5                	mov    %esp,%ebp
80104a93:	57                   	push   %edi
80104a94:	8b 55 08             	mov    0x8(%ebp),%edx
80104a97:	8b 45 10             	mov    0x10(%ebp),%eax
80104a9a:	56                   	push   %esi
80104a9b:	8b 75 0c             	mov    0xc(%ebp),%esi
  const char *s;
  char *d;

  s = src;
  d = dst;
  if(s < d && s + n > d){
80104a9e:	39 d6                	cmp    %edx,%esi
80104aa0:	73 26                	jae    80104ac8 <memmove+0x38>
80104aa2:	8d 0c 06             	lea    (%esi,%eax,1),%ecx
80104aa5:	39 ca                	cmp    %ecx,%edx
80104aa7:	73 1f                	jae    80104ac8 <memmove+0x38>
    s += n;
    d += n;
    while(n-- > 0)
80104aa9:	85 c0                	test   %eax,%eax
80104aab:	74 0f                	je     80104abc <memmove+0x2c>
80104aad:	83 e8 01             	sub    $0x1,%eax
      *--d = *--s;
80104ab0:	0f b6 0c 06          	movzbl (%esi,%eax,1),%ecx
80104ab4:	88 0c 02             	mov    %cl,(%edx,%eax,1)
    while(n-- > 0)
80104ab7:	83 e8 01             	sub    $0x1,%eax
80104aba:	73 f4                	jae    80104ab0 <memmove+0x20>
  } else
    while(n-- > 0)
      *d++ = *s++;

  return dst;
}
80104abc:	5e                   	pop    %esi
80104abd:	89 d0                	mov    %edx,%eax
80104abf:	5f                   	pop    %edi
80104ac0:	5d                   	pop    %ebp
80104ac1:	c3                   	ret
80104ac2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    while(n-- > 0)
80104ac8:	8d 0c 06             	lea    (%esi,%eax,1),%ecx
80104acb:	89 d7                	mov    %edx,%edi
80104acd:	85 c0                	test   %eax,%eax
80104acf:	74 eb                	je     80104abc <memmove+0x2c>
80104ad1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80104ad8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104adf:	00 
      *d++ = *s++;
80104ae0:	a4                   	movsb  %ds:(%esi),%es:(%edi)
    while(n-- > 0)
80104ae1:	39 f1                	cmp    %esi,%ecx
80104ae3:	75 fb                	jne    80104ae0 <memmove+0x50>
}
80104ae5:	5e                   	pop    %esi
80104ae6:	89 d0                	mov    %edx,%eax
80104ae8:	5f                   	pop    %edi
80104ae9:	5d                   	pop    %ebp
80104aea:	c3                   	ret
80104aeb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80104af0 <memcpy>:

// memcpy exists to placate GCC.  Use memmove.
void*
memcpy(void *dst, const void *src, uint n)
{
  return memmove(dst, src, n);
80104af0:	eb 9e                	jmp    80104a90 <memmove>
80104af2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80104af8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104aff:	00 

80104b00 <strncmp>:
}

int
strncmp(const char *p, const char *q, uint n)
{
80104b00:	55                   	push   %ebp
80104b01:	89 e5                	mov    %esp,%ebp
80104b03:	53                   	push   %ebx
80104b04:	8b 55 10             	mov    0x10(%ebp),%edx
80104b07:	8b 45 08             	mov    0x8(%ebp),%eax
80104b0a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  while(n > 0 && *p && *p == *q)
80104b0d:	85 d2                	test   %edx,%edx
80104b0f:	75 16                	jne    80104b27 <strncmp+0x27>
80104b11:	eb 2d                	jmp    80104b40 <strncmp+0x40>
80104b13:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80104b18:	3a 19                	cmp    (%ecx),%bl
80104b1a:	75 12                	jne    80104b2e <strncmp+0x2e>
    n--, p++, q++;
80104b1c:	83 c0 01             	add    $0x1,%eax
80104b1f:	83 c1 01             	add    $0x1,%ecx
  while(n > 0 && *p && *p == *q)
80104b22:	83 ea 01             	sub    $0x1,%edx
80104b25:	74 19                	je     80104b40 <strncmp+0x40>
80104b27:	0f b6 18             	movzbl (%eax),%ebx
80104b2a:	84 db                	test   %bl,%bl
80104b2c:	75 ea                	jne    80104b18 <strncmp+0x18>
  if(n == 0)
    return 0;
  return (uchar)*p - (uchar)*q;
80104b2e:	0f b6 00             	movzbl (%eax),%eax
80104b31:	0f b6 11             	movzbl (%ecx),%edx
}
80104b34:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104b37:	c9                   	leave
  return (uchar)*p - (uchar)*q;
80104b38:	29 d0                	sub    %edx,%eax
}
80104b3a:	c3                   	ret
80104b3b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80104b40:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    return 0;
80104b43:	31 c0                	xor    %eax,%eax
}
80104b45:	c9                   	leave
80104b46:	c3                   	ret
80104b47:	90                   	nop
80104b48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104b4f:	00 

80104b50 <strncpy>:

char*
strncpy(char *s, const char *t, int n)
{
80104b50:	55                   	push   %ebp
80104b51:	89 e5                	mov    %esp,%ebp
80104b53:	53                   	push   %ebx
80104b54:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80104b57:	8b 55 10             	mov    0x10(%ebp),%edx
  char *os;

  os = s;
  while(n-- > 0 && (*s++ = *t++) != 0)
80104b5a:	8b 45 08             	mov    0x8(%ebp),%eax
80104b5d:	eb 14                	jmp    80104b73 <strncpy+0x23>
80104b5f:	90                   	nop
80104b60:	0f b6 19             	movzbl (%ecx),%ebx
80104b63:	83 c1 01             	add    $0x1,%ecx
80104b66:	83 c0 01             	add    $0x1,%eax
80104b69:	88 58 ff             	mov    %bl,-0x1(%eax)
80104b6c:	84 db                	test   %bl,%bl
80104b6e:	74 10                	je     80104b80 <strncpy+0x30>
80104b70:	83 ea 01             	sub    $0x1,%edx
80104b73:	85 d2                	test   %edx,%edx
80104b75:	7f e9                	jg     80104b60 <strncpy+0x10>
    ;
  while(n-- > 0)
    *s++ = 0;
  return os;
}
80104b77:	8b 45 08             	mov    0x8(%ebp),%eax
80104b7a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104b7d:	c9                   	leave
80104b7e:	c3                   	ret
80104b7f:	90                   	nop
  while(n-- > 0)
80104b80:	8d 4c 10 ff          	lea    -0x1(%eax,%edx,1),%ecx
80104b84:	83 ea 01             	sub    $0x1,%edx
80104b87:	74 ee                	je     80104b77 <strncpy+0x27>
80104b89:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    *s++ = 0;
80104b90:	83 c0 01             	add    $0x1,%eax
80104b93:	89 ca                	mov    %ecx,%edx
80104b95:	c6 40 ff 00          	movb   $0x0,-0x1(%eax)
  while(n-- > 0)
80104b99:	29 c2                	sub    %eax,%edx
80104b9b:	85 d2                	test   %edx,%edx
80104b9d:	7f f1                	jg     80104b90 <strncpy+0x40>
}
80104b9f:	8b 45 08             	mov    0x8(%ebp),%eax
80104ba2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104ba5:	c9                   	leave
80104ba6:	c3                   	ret
80104ba7:	90                   	nop
80104ba8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104baf:	00 

80104bb0 <safestrcpy>:

// Like strncpy but guaranteed to NUL-terminate.
char*
safestrcpy(char *s, const char *t, int n)
{
80104bb0:	55                   	push   %ebp
80104bb1:	89 e5                	mov    %esp,%ebp
80104bb3:	53                   	push   %ebx
80104bb4:	8b 55 10             	mov    0x10(%ebp),%edx
80104bb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  char *os;

  os = s;
  if(n <= 0)
80104bba:	85 d2                	test   %edx,%edx
80104bbc:	7e 39                	jle    80104bf7 <safestrcpy+0x47>
80104bbe:	8d 5c 10 ff          	lea    -0x1(%eax,%edx,1),%ebx
80104bc2:	8b 55 08             	mov    0x8(%ebp),%edx
80104bc5:	eb 29                	jmp    80104bf0 <safestrcpy+0x40>
80104bc7:	eb 17                	jmp    80104be0 <safestrcpy+0x30>
80104bc9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80104bd0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104bd7:	00 
80104bd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104bdf:	00 
    return os;
  while(--n > 0 && (*s++ = *t++) != 0)
80104be0:	0f b6 08             	movzbl (%eax),%ecx
80104be3:	83 c0 01             	add    $0x1,%eax
80104be6:	83 c2 01             	add    $0x1,%edx
80104be9:	88 4a ff             	mov    %cl,-0x1(%edx)
80104bec:	84 c9                	test   %cl,%cl
80104bee:	74 04                	je     80104bf4 <safestrcpy+0x44>
80104bf0:	39 d8                	cmp    %ebx,%eax
80104bf2:	75 ec                	jne    80104be0 <safestrcpy+0x30>
    ;
  *s = 0;
80104bf4:	c6 02 00             	movb   $0x0,(%edx)
  return os;
}
80104bf7:	8b 45 08             	mov    0x8(%ebp),%eax
80104bfa:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104bfd:	c9                   	leave
80104bfe:	c3                   	ret
80104bff:	90                   	nop

80104c00 <strlen>:

int
strlen(const char *s)
{
80104c00:	55                   	push   %ebp
  int n;

  for(n = 0; s[n]; n++)
80104c01:	31 c0                	xor    %eax,%eax
{
80104c03:	89 e5                	mov    %esp,%ebp
80104c05:	8b 55 08             	mov    0x8(%ebp),%edx
  for(n = 0; s[n]; n++)
80104c08:	80 3a 00             	cmpb   $0x0,(%edx)
80104c0b:	74 0c                	je     80104c19 <strlen+0x19>
80104c0d:	8d 76 00             	lea    0x0(%esi),%esi
80104c10:	83 c0 01             	add    $0x1,%eax
80104c13:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
80104c17:	75 f7                	jne    80104c10 <strlen+0x10>
    ;
  return n;
}
80104c19:	5d                   	pop    %ebp
80104c1a:	c3                   	ret

80104c1b <swtch>:
# a struct context, and save its address in *old.
# Switch stacks to new and pop previously-saved registers.

.globl swtch
swtch:
  movl 4(%esp), %eax
80104c1b:	8b 44 24 04          	mov    0x4(%esp),%eax
  movl 8(%esp), %edx
80104c1f:	8b 54 24 08          	mov    0x8(%esp),%edx

  # Save old callee-saved registers
  pushl %ebp
80104c23:	55                   	push   %ebp
  pushl %ebx
80104c24:	53                   	push   %ebx
  pushl %esi
80104c25:	56                   	push   %esi
  pushl %edi
80104c26:	57                   	push   %edi

  # Switch stacks
  movl %esp, (%eax)
80104c27:	89 20                	mov    %esp,(%eax)
  movl %edx, %esp
80104c29:	89 d4                	mov    %edx,%esp

  # Load new callee-saved registers
  popl %edi
80104c2b:	5f                   	pop    %edi
  popl %esi
80104c2c:	5e                   	pop    %esi
  popl %ebx
80104c2d:	5b                   	pop    %ebx
  popl %ebp
80104c2e:	5d                   	pop    %ebp
  ret
80104c2f:	c3                   	ret

80104c30 <fetchint>:
// to a saved program counter, and then the first argument.

// Fetch the int at addr from the current process.
int
fetchint(uint addr, int *ip)
{
80104c30:	55                   	push   %ebp
80104c31:	89 e5                	mov    %esp,%ebp
80104c33:	53                   	push   %ebx
80104c34:	83 ec 04             	sub    $0x4,%esp
80104c37:	8b 5d 08             	mov    0x8(%ebp),%ebx
  struct proc *curproc = myproc();
80104c3a:	e8 e1 ef ff ff       	call   80103c20 <myproc>

  if(addr >= curproc->sz || addr+4 > curproc->sz)
80104c3f:	8b 00                	mov    (%eax),%eax
80104c41:	39 c3                	cmp    %eax,%ebx
80104c43:	73 1b                	jae    80104c60 <fetchint+0x30>
80104c45:	8d 53 04             	lea    0x4(%ebx),%edx
80104c48:	39 d0                	cmp    %edx,%eax
80104c4a:	72 14                	jb     80104c60 <fetchint+0x30>
    return -1;
  *ip = *(int*)(addr);
80104c4c:	8b 45 0c             	mov    0xc(%ebp),%eax
80104c4f:	8b 13                	mov    (%ebx),%edx
80104c51:	89 10                	mov    %edx,(%eax)
  return 0;
80104c53:	31 c0                	xor    %eax,%eax
}
80104c55:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104c58:	c9                   	leave
80104c59:	c3                   	ret
80104c5a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return -1;
80104c60:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80104c65:	eb ee                	jmp    80104c55 <fetchint+0x25>
80104c67:	90                   	nop
80104c68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104c6f:	00 

80104c70 <fetchstr>:
// Fetch the nul-terminated string at addr from the current process.
// Doesn't actually copy the string - just sets *pp to point at it.
// Returns length of string, not including nul.
int
fetchstr(uint addr, char **pp)
{
80104c70:	55                   	push   %ebp
80104c71:	89 e5                	mov    %esp,%ebp
80104c73:	53                   	push   %ebx
80104c74:	83 ec 04             	sub    $0x4,%esp
80104c77:	8b 5d 08             	mov    0x8(%ebp),%ebx
  char *s, *ep;
  struct proc *curproc = myproc();
80104c7a:	e8 a1 ef ff ff       	call   80103c20 <myproc>

  if(addr >= curproc->sz)
80104c7f:	3b 18                	cmp    (%eax),%ebx
80104c81:	73 35                	jae    80104cb8 <fetchstr+0x48>
    return -1;
  *pp = (char*)addr;
80104c83:	8b 55 0c             	mov    0xc(%ebp),%edx
80104c86:	89 1a                	mov    %ebx,(%edx)
  ep = (char*)curproc->sz;
80104c88:	8b 10                	mov    (%eax),%edx
  for(s = *pp; s < ep; s++){
80104c8a:	39 d3                	cmp    %edx,%ebx
80104c8c:	73 2a                	jae    80104cb8 <fetchstr+0x48>
80104c8e:	89 d8                	mov    %ebx,%eax
80104c90:	eb 15                	jmp    80104ca7 <fetchstr+0x37>
80104c92:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80104c98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104c9f:	00 
80104ca0:	83 c0 01             	add    $0x1,%eax
80104ca3:	39 d0                	cmp    %edx,%eax
80104ca5:	73 11                	jae    80104cb8 <fetchstr+0x48>
    if(*s == 0)
80104ca7:	80 38 00             	cmpb   $0x0,(%eax)
80104caa:	75 f4                	jne    80104ca0 <fetchstr+0x30>
      return s - *pp;
80104cac:	29 d8                	sub    %ebx,%eax
  }
  return -1;
}
80104cae:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104cb1:	c9                   	leave
80104cb2:	c3                   	ret
80104cb3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80104cb8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    return -1;
80104cbb:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80104cc0:	c9                   	leave
80104cc1:	c3                   	ret
80104cc2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80104cc8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104ccf:	00 

80104cd0 <argint>:

// Fetch the nth 32-bit system call argument.
int
argint(int n, int *ip)
{
80104cd0:	55                   	push   %ebp
80104cd1:	89 e5                	mov    %esp,%ebp
80104cd3:	56                   	push   %esi
80104cd4:	53                   	push   %ebx
  return fetchint((myproc()->tf->esp) + 4 + 4*n, ip);
80104cd5:	e8 46 ef ff ff       	call   80103c20 <myproc>
80104cda:	8b 55 08             	mov    0x8(%ebp),%edx
80104cdd:	8b 40 18             	mov    0x18(%eax),%eax
80104ce0:	8b 40 44             	mov    0x44(%eax),%eax
80104ce3:	8d 1c 90             	lea    (%eax,%edx,4),%ebx
  struct proc *curproc = myproc();
80104ce6:	e8 35 ef ff ff       	call   80103c20 <myproc>
  return fetchint((myproc()->tf->esp) + 4 + 4*n, ip);
80104ceb:	8d 73 04             	lea    0x4(%ebx),%esi
  if(addr >= curproc->sz || addr+4 > curproc->sz)
80104cee:	8b 00                	mov    (%eax),%eax
80104cf0:	39 c6                	cmp    %eax,%esi
80104cf2:	73 1c                	jae    80104d10 <argint+0x40>
80104cf4:	8d 53 08             	lea    0x8(%ebx),%edx
80104cf7:	39 d0                	cmp    %edx,%eax
80104cf9:	72 15                	jb     80104d10 <argint+0x40>
  *ip = *(int*)(addr);
80104cfb:	8b 45 0c             	mov    0xc(%ebp),%eax
80104cfe:	8b 53 04             	mov    0x4(%ebx),%edx
80104d01:	89 10                	mov    %edx,(%eax)
  return 0;
80104d03:	31 c0                	xor    %eax,%eax
}
80104d05:	5b                   	pop    %ebx
80104d06:	5e                   	pop    %esi
80104d07:	5d                   	pop    %ebp
80104d08:	c3                   	ret
80104d09:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    return -1;
80104d10:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  return fetchint((myproc()->tf->esp) + 4 + 4*n, ip);
80104d15:	eb ee                	jmp    80104d05 <argint+0x35>
80104d17:	90                   	nop
80104d18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104d1f:	00 

80104d20 <argptr>:
// Fetch the nth word-sized system call argument as a pointer
// to a block of memory of size bytes.  Check that the pointer
// lies within the process address space.
int
argptr(int n, char **pp, int size)
{
80104d20:	55                   	push   %ebp
80104d21:	89 e5                	mov    %esp,%ebp
80104d23:	57                   	push   %edi
80104d24:	56                   	push   %esi
80104d25:	53                   	push   %ebx
80104d26:	83 ec 0c             	sub    $0xc,%esp
  int i;
  struct proc *curproc = myproc();
80104d29:	e8 f2 ee ff ff       	call   80103c20 <myproc>
80104d2e:	89 c6                	mov    %eax,%esi
  return fetchint((myproc()->tf->esp) + 4 + 4*n, ip);
80104d30:	e8 eb ee ff ff       	call   80103c20 <myproc>
80104d35:	8b 55 08             	mov    0x8(%ebp),%edx
80104d38:	8b 40 18             	mov    0x18(%eax),%eax
80104d3b:	8b 40 44             	mov    0x44(%eax),%eax
80104d3e:	8d 3c 90             	lea    (%eax,%edx,4),%edi
  struct proc *curproc = myproc();
80104d41:	e8 da ee ff ff       	call   80103c20 <myproc>
  return fetchint((myproc()->tf->esp) + 4 + 4*n, ip);
80104d46:	8d 5f 04             	lea    0x4(%edi),%ebx
  if(addr >= curproc->sz || addr+4 > curproc->sz)
80104d49:	8b 00                	mov    (%eax),%eax
80104d4b:	39 c3                	cmp    %eax,%ebx
80104d4d:	73 31                	jae    80104d80 <argptr+0x60>
80104d4f:	8d 57 08             	lea    0x8(%edi),%edx
80104d52:	39 d0                	cmp    %edx,%eax
80104d54:	72 2a                	jb     80104d80 <argptr+0x60>
 
  if(argint(n, &i) < 0)
    return -1;
  if(size < 0 || (uint)i >= curproc->sz || (uint)i+size > curproc->sz)
80104d56:	8b 45 10             	mov    0x10(%ebp),%eax
80104d59:	85 c0                	test   %eax,%eax
80104d5b:	78 23                	js     80104d80 <argptr+0x60>
  *ip = *(int*)(addr);
80104d5d:	8b 57 04             	mov    0x4(%edi),%edx
  if(size < 0 || (uint)i >= curproc->sz || (uint)i+size > curproc->sz)
80104d60:	8b 0e                	mov    (%esi),%ecx
80104d62:	39 ca                	cmp    %ecx,%edx
80104d64:	73 1a                	jae    80104d80 <argptr+0x60>
80104d66:	8b 45 10             	mov    0x10(%ebp),%eax
80104d69:	01 d0                	add    %edx,%eax
80104d6b:	39 c1                	cmp    %eax,%ecx
80104d6d:	72 11                	jb     80104d80 <argptr+0x60>
    return -1;
  *pp = (char*)i;
80104d6f:	8b 45 0c             	mov    0xc(%ebp),%eax
80104d72:	89 10                	mov    %edx,(%eax)
  return 0;
80104d74:	31 c0                	xor    %eax,%eax
}
80104d76:	83 c4 0c             	add    $0xc,%esp
80104d79:	5b                   	pop    %ebx
80104d7a:	5e                   	pop    %esi
80104d7b:	5f                   	pop    %edi
80104d7c:	5d                   	pop    %ebp
80104d7d:	c3                   	ret
80104d7e:	66 90                	xchg   %ax,%ax
    return -1;
80104d80:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80104d85:	eb ef                	jmp    80104d76 <argptr+0x56>
80104d87:	90                   	nop
80104d88:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104d8f:	00 

80104d90 <argstr>:
// Check that the pointer is valid and the string is nul-terminated.
// (There is no shared writable memory, so the string can't change
// between this check and being used by the kernel.)
int
argstr(int n, char **pp)
{
80104d90:	55                   	push   %ebp
80104d91:	89 e5                	mov    %esp,%ebp
80104d93:	56                   	push   %esi
80104d94:	53                   	push   %ebx
  return fetchint((myproc()->tf->esp) + 4 + 4*n, ip);
80104d95:	e8 86 ee ff ff       	call   80103c20 <myproc>
80104d9a:	8b 55 08             	mov    0x8(%ebp),%edx
80104d9d:	8b 40 18             	mov    0x18(%eax),%eax
80104da0:	8b 40 44             	mov    0x44(%eax),%eax
80104da3:	8d 1c 90             	lea    (%eax,%edx,4),%ebx
  struct proc *curproc = myproc();
80104da6:	e8 75 ee ff ff       	call   80103c20 <myproc>
  return fetchint((myproc()->tf->esp) + 4 + 4*n, ip);
80104dab:	8d 73 04             	lea    0x4(%ebx),%esi
  if(addr >= curproc->sz || addr+4 > curproc->sz)
80104dae:	8b 00                	mov    (%eax),%eax
80104db0:	39 c6                	cmp    %eax,%esi
80104db2:	73 44                	jae    80104df8 <argstr+0x68>
80104db4:	8d 53 08             	lea    0x8(%ebx),%edx
80104db7:	39 d0                	cmp    %edx,%eax
80104db9:	72 3d                	jb     80104df8 <argstr+0x68>
  *ip = *(int*)(addr);
80104dbb:	8b 5b 04             	mov    0x4(%ebx),%ebx
  struct proc *curproc = myproc();
80104dbe:	e8 5d ee ff ff       	call   80103c20 <myproc>
  if(addr >= curproc->sz)
80104dc3:	3b 18                	cmp    (%eax),%ebx
80104dc5:	73 31                	jae    80104df8 <argstr+0x68>
  *pp = (char*)addr;
80104dc7:	8b 55 0c             	mov    0xc(%ebp),%edx
80104dca:	89 1a                	mov    %ebx,(%edx)
  ep = (char*)curproc->sz;
80104dcc:	8b 10                	mov    (%eax),%edx
  for(s = *pp; s < ep; s++){
80104dce:	39 d3                	cmp    %edx,%ebx
80104dd0:	73 26                	jae    80104df8 <argstr+0x68>
80104dd2:	89 d8                	mov    %ebx,%eax
80104dd4:	eb 11                	jmp    80104de7 <argstr+0x57>
80104dd6:	66 90                	xchg   %ax,%ax
80104dd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104ddf:	00 
80104de0:	83 c0 01             	add    $0x1,%eax
80104de3:	39 d0                	cmp    %edx,%eax
80104de5:	73 11                	jae    80104df8 <argstr+0x68>
    if(*s == 0)
80104de7:	80 38 00             	cmpb   $0x0,(%eax)
80104dea:	75 f4                	jne    80104de0 <argstr+0x50>
      return s - *pp;
80104dec:	29 d8                	sub    %ebx,%eax
  int addr;
  if(argint(n, &addr) < 0)
    return -1;
  return fetchstr(addr, pp);
}
80104dee:	5b                   	pop    %ebx
80104def:	5e                   	pop    %esi
80104df0:	5d                   	pop    %ebp
80104df1:	c3                   	ret
80104df2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80104df8:	5b                   	pop    %ebx
    return -1;
80104df9:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80104dfe:	5e                   	pop    %esi
80104dff:	5d                   	pop    %ebp
80104e00:	c3                   	ret
80104e01:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80104e08:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104e0f:	00 

80104e10 <syscall>:
[SYS_close]   sys_close,
};

void
syscall(void)
{
80104e10:	55                   	push   %ebp
80104e11:	89 e5                	mov    %esp,%ebp
80104e13:	53                   	push   %ebx
80104e14:	83 ec 04             	sub    $0x4,%esp
  int num;
  struct proc *curproc = myproc();
80104e17:	e8 04 ee ff ff       	call   80103c20 <myproc>
80104e1c:	89 c3                	mov    %eax,%ebx

  num = curproc->tf->eax;
80104e1e:	8b 40 18             	mov    0x18(%eax),%eax
80104e21:	8b 40 1c             	mov    0x1c(%eax),%eax
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
80104e24:	8d 50 ff             	lea    -0x1(%eax),%edx
80104e27:	83 fa 14             	cmp    $0x14,%edx
80104e2a:	77 24                	ja     80104e50 <syscall+0x40>
80104e2c:	8b 14 85 20 7e 10 80 	mov    -0x7fef81e0(,%eax,4),%edx
80104e33:	85 d2                	test   %edx,%edx
80104e35:	74 19                	je     80104e50 <syscall+0x40>
    curproc->tf->eax = syscalls[num]();
80104e37:	ff d2                	call   *%edx
80104e39:	89 c2                	mov    %eax,%edx
80104e3b:	8b 43 18             	mov    0x18(%ebx),%eax
80104e3e:	89 50 1c             	mov    %edx,0x1c(%eax)
  } else {
    cprintf("%d %s: unknown sys call %d\n",
            curproc->pid, curproc->name, num);
    curproc->tf->eax = -1;
  }
}
80104e41:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104e44:	c9                   	leave
80104e45:	c3                   	ret
80104e46:	66 90                	xchg   %ax,%ax
80104e48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104e4f:	00 
    cprintf("%d %s: unknown sys call %d\n",
80104e50:	50                   	push   %eax
            curproc->pid, curproc->name, num);
80104e51:	8d 43 6c             	lea    0x6c(%ebx),%eax
    cprintf("%d %s: unknown sys call %d\n",
80104e54:	50                   	push   %eax
80104e55:	ff 73 10             	push   0x10(%ebx)
80104e58:	68 b5 78 10 80       	push   $0x801078b5
80104e5d:	e8 6e b8 ff ff       	call   801006d0 <cprintf>
    curproc->tf->eax = -1;
80104e62:	8b 43 18             	mov    0x18(%ebx),%eax
80104e65:	83 c4 10             	add    $0x10,%esp
80104e68:	c7 40 1c ff ff ff ff 	movl   $0xffffffff,0x1c(%eax)
}
80104e6f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104e72:	c9                   	leave
80104e73:	c3                   	ret
80104e74:	66 90                	xchg   %ax,%ax
80104e76:	66 90                	xchg   %ax,%ax
80104e78:	66 90                	xchg   %ax,%ax
80104e7a:	66 90                	xchg   %ax,%ax
80104e7c:	66 90                	xchg   %ax,%ax
80104e7e:	66 90                	xchg   %ax,%ax

80104e80 <create>:
  return -1;
}

static struct inode*
create(char *path, short type, short major, short minor)
{
80104e80:	55                   	push   %ebp
80104e81:	89 e5                	mov    %esp,%ebp
80104e83:	57                   	push   %edi
80104e84:	56                   	push   %esi
80104e85:	53                   	push   %ebx
  struct inode *ip, *dp;
  char name[DIRSIZ];

  if((dp = nameiparent(path, name)) == 0)
80104e86:	8d 5d da             	lea    -0x26(%ebp),%ebx
{
80104e89:	83 ec 34             	sub    $0x34,%esp
80104e8c:	89 4d cc             	mov    %ecx,-0x34(%ebp)
80104e8f:	8b 4d 08             	mov    0x8(%ebp),%ecx
80104e92:	89 55 d4             	mov    %edx,-0x2c(%ebp)
80104e95:	89 4d d0             	mov    %ecx,-0x30(%ebp)
  if((dp = nameiparent(path, name)) == 0)
80104e98:	53                   	push   %ebx
80104e99:	50                   	push   %eax
80104e9a:	e8 01 d4 ff ff       	call   801022a0 <nameiparent>
80104e9f:	83 c4 10             	add    $0x10,%esp
80104ea2:	85 c0                	test   %eax,%eax
80104ea4:	74 5e                	je     80104f04 <create+0x84>
    return 0;
  ilock(dp);
80104ea6:	83 ec 0c             	sub    $0xc,%esp
80104ea9:	89 c6                	mov    %eax,%esi
80104eab:	50                   	push   %eax
80104eac:	e8 8f ca ff ff       	call   80101940 <ilock>

  if((ip = dirlookup(dp, name, 0)) != 0){
80104eb1:	83 c4 0c             	add    $0xc,%esp
80104eb4:	6a 00                	push   $0x0
80104eb6:	53                   	push   %ebx
80104eb7:	56                   	push   %esi
80104eb8:	e8 03 d0 ff ff       	call   80101ec0 <dirlookup>
80104ebd:	83 c4 10             	add    $0x10,%esp
80104ec0:	89 c7                	mov    %eax,%edi
80104ec2:	85 c0                	test   %eax,%eax
80104ec4:	74 4a                	je     80104f10 <create+0x90>
    iunlockput(dp);
80104ec6:	83 ec 0c             	sub    $0xc,%esp
80104ec9:	56                   	push   %esi
80104eca:	e8 31 cd ff ff       	call   80101c00 <iunlockput>
    ilock(ip);
80104ecf:	89 3c 24             	mov    %edi,(%esp)
80104ed2:	e8 69 ca ff ff       	call   80101940 <ilock>
    if(type == T_FILE && ip->type == T_FILE)
80104ed7:	83 c4 10             	add    $0x10,%esp
80104eda:	66 83 7d d4 02       	cmpw   $0x2,-0x2c(%ebp)
80104edf:	75 17                	jne    80104ef8 <create+0x78>
80104ee1:	66 83 7f 50 02       	cmpw   $0x2,0x50(%edi)
80104ee6:	75 10                	jne    80104ef8 <create+0x78>
    panic("create: dirlink");

  iunlockput(dp);

  return ip;
}
80104ee8:	8d 65 f4             	lea    -0xc(%ebp),%esp
80104eeb:	89 f8                	mov    %edi,%eax
80104eed:	5b                   	pop    %ebx
80104eee:	5e                   	pop    %esi
80104eef:	5f                   	pop    %edi
80104ef0:	5d                   	pop    %ebp
80104ef1:	c3                   	ret
80104ef2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    iunlockput(ip);
80104ef8:	83 ec 0c             	sub    $0xc,%esp
80104efb:	57                   	push   %edi
80104efc:	e8 ff cc ff ff       	call   80101c00 <iunlockput>
    return 0;
80104f01:	83 c4 10             	add    $0x10,%esp
}
80104f04:	8d 65 f4             	lea    -0xc(%ebp),%esp
    return 0;
80104f07:	31 ff                	xor    %edi,%edi
}
80104f09:	5b                   	pop    %ebx
80104f0a:	89 f8                	mov    %edi,%eax
80104f0c:	5e                   	pop    %esi
80104f0d:	5f                   	pop    %edi
80104f0e:	5d                   	pop    %ebp
80104f0f:	c3                   	ret
  if((ip = ialloc(dp->dev, type)) == 0)
80104f10:	0f bf 45 d4          	movswl -0x2c(%ebp),%eax
80104f14:	83 ec 08             	sub    $0x8,%esp
80104f17:	50                   	push   %eax
80104f18:	ff 36                	push   (%esi)
80104f1a:	e8 71 c8 ff ff       	call   80101790 <ialloc>
80104f1f:	83 c4 10             	add    $0x10,%esp
80104f22:	89 c7                	mov    %eax,%edi
80104f24:	85 c0                	test   %eax,%eax
80104f26:	0f 84 af 00 00 00    	je     80104fdb <create+0x15b>
  ilock(ip);
80104f2c:	83 ec 0c             	sub    $0xc,%esp
80104f2f:	50                   	push   %eax
80104f30:	e8 0b ca ff ff       	call   80101940 <ilock>
  ip->major = major;
80104f35:	0f b7 45 cc          	movzwl -0x34(%ebp),%eax
80104f39:	66 89 47 52          	mov    %ax,0x52(%edi)
  ip->minor = minor;
80104f3d:	0f b7 45 d0          	movzwl -0x30(%ebp),%eax
80104f41:	66 89 47 54          	mov    %ax,0x54(%edi)
  ip->nlink = 1;
80104f45:	b8 01 00 00 00       	mov    $0x1,%eax
80104f4a:	66 89 47 56          	mov    %ax,0x56(%edi)
  iupdate(ip);
80104f4e:	89 3c 24             	mov    %edi,(%esp)
80104f51:	e8 1a c9 ff ff       	call   80101870 <iupdate>
  if(type == T_DIR){  // Create . and .. entries.
80104f56:	83 c4 10             	add    $0x10,%esp
80104f59:	66 83 7d d4 01       	cmpw   $0x1,-0x2c(%ebp)
80104f5e:	74 30                	je     80104f90 <create+0x110>
  if(dirlink(dp, name, ip->inum) < 0)
80104f60:	83 ec 04             	sub    $0x4,%esp
80104f63:	ff 77 04             	push   0x4(%edi)
80104f66:	53                   	push   %ebx
80104f67:	56                   	push   %esi
80104f68:	e8 53 d2 ff ff       	call   801021c0 <dirlink>
80104f6d:	83 c4 10             	add    $0x10,%esp
80104f70:	85 c0                	test   %eax,%eax
80104f72:	78 74                	js     80104fe8 <create+0x168>
  iunlockput(dp);
80104f74:	83 ec 0c             	sub    $0xc,%esp
80104f77:	56                   	push   %esi
80104f78:	e8 83 cc ff ff       	call   80101c00 <iunlockput>
  return ip;
80104f7d:	83 c4 10             	add    $0x10,%esp
}
80104f80:	8d 65 f4             	lea    -0xc(%ebp),%esp
80104f83:	89 f8                	mov    %edi,%eax
80104f85:	5b                   	pop    %ebx
80104f86:	5e                   	pop    %esi
80104f87:	5f                   	pop    %edi
80104f88:	5d                   	pop    %ebp
80104f89:	c3                   	ret
80104f8a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    iupdate(dp);
80104f90:	83 ec 0c             	sub    $0xc,%esp
    dp->nlink++;  // for ".."
80104f93:	66 83 46 56 01       	addw   $0x1,0x56(%esi)
    iupdate(dp);
80104f98:	56                   	push   %esi
80104f99:	e8 d2 c8 ff ff       	call   80101870 <iupdate>
    if(dirlink(ip, ".", ip->inum) < 0 || dirlink(ip, "..", dp->inum) < 0)
80104f9e:	83 c4 0c             	add    $0xc,%esp
80104fa1:	ff 77 04             	push   0x4(%edi)
80104fa4:	68 ed 78 10 80       	push   $0x801078ed
80104fa9:	57                   	push   %edi
80104faa:	e8 11 d2 ff ff       	call   801021c0 <dirlink>
80104faf:	83 c4 10             	add    $0x10,%esp
80104fb2:	85 c0                	test   %eax,%eax
80104fb4:	78 18                	js     80104fce <create+0x14e>
80104fb6:	83 ec 04             	sub    $0x4,%esp
80104fb9:	ff 76 04             	push   0x4(%esi)
80104fbc:	68 ec 78 10 80       	push   $0x801078ec
80104fc1:	57                   	push   %edi
80104fc2:	e8 f9 d1 ff ff       	call   801021c0 <dirlink>
80104fc7:	83 c4 10             	add    $0x10,%esp
80104fca:	85 c0                	test   %eax,%eax
80104fcc:	79 92                	jns    80104f60 <create+0xe0>
      panic("create dots");
80104fce:	83 ec 0c             	sub    $0xc,%esp
80104fd1:	68 e0 78 10 80       	push   $0x801078e0
80104fd6:	e8 c5 b3 ff ff       	call   801003a0 <panic>
    panic("create: ialloc");
80104fdb:	83 ec 0c             	sub    $0xc,%esp
80104fde:	68 d1 78 10 80       	push   $0x801078d1
80104fe3:	e8 b8 b3 ff ff       	call   801003a0 <panic>
    panic("create: dirlink");
80104fe8:	83 ec 0c             	sub    $0xc,%esp
80104feb:	68 ef 78 10 80       	push   $0x801078ef
80104ff0:	e8 ab b3 ff ff       	call   801003a0 <panic>
80104ff5:	8d 76 00             	lea    0x0(%esi),%esi
80104ff8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104fff:	00 

80105000 <sys_dup>:
{
80105000:	55                   	push   %ebp
80105001:	89 e5                	mov    %esp,%ebp
80105003:	56                   	push   %esi
80105004:	53                   	push   %ebx
  if(argint(n, &fd) < 0)
80105005:	8d 45 f4             	lea    -0xc(%ebp),%eax
{
80105008:	83 ec 18             	sub    $0x18,%esp
  if(argint(n, &fd) < 0)
8010500b:	50                   	push   %eax
8010500c:	6a 00                	push   $0x0
8010500e:	e8 bd fc ff ff       	call   80104cd0 <argint>
80105013:	83 c4 10             	add    $0x10,%esp
80105016:	85 c0                	test   %eax,%eax
80105018:	78 36                	js     80105050 <sys_dup+0x50>
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == 0)
8010501a:	83 7d f4 0f          	cmpl   $0xf,-0xc(%ebp)
8010501e:	77 30                	ja     80105050 <sys_dup+0x50>
80105020:	e8 fb eb ff ff       	call   80103c20 <myproc>
80105025:	8b 55 f4             	mov    -0xc(%ebp),%edx
80105028:	8b 74 90 28          	mov    0x28(%eax,%edx,4),%esi
8010502c:	85 f6                	test   %esi,%esi
8010502e:	74 20                	je     80105050 <sys_dup+0x50>
  struct proc *curproc = myproc();
80105030:	e8 eb eb ff ff       	call   80103c20 <myproc>
  for(fd = 0; fd < NOFILE; fd++){
80105035:	31 db                	xor    %ebx,%ebx
80105037:	90                   	nop
80105038:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010503f:	00 
    if(curproc->ofile[fd] == 0){
80105040:	8b 54 98 28          	mov    0x28(%eax,%ebx,4),%edx
80105044:	85 d2                	test   %edx,%edx
80105046:	74 18                	je     80105060 <sys_dup+0x60>
  for(fd = 0; fd < NOFILE; fd++){
80105048:	83 c3 01             	add    $0x1,%ebx
8010504b:	83 fb 10             	cmp    $0x10,%ebx
8010504e:	75 f0                	jne    80105040 <sys_dup+0x40>
    return -1;
80105050:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
80105055:	eb 19                	jmp    80105070 <sys_dup+0x70>
80105057:	90                   	nop
80105058:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010505f:	00 
  filedup(f);
80105060:	83 ec 0c             	sub    $0xc,%esp
      curproc->ofile[fd] = f;
80105063:	89 74 98 28          	mov    %esi,0x28(%eax,%ebx,4)
  filedup(f);
80105067:	56                   	push   %esi
80105068:	e8 c3 be ff ff       	call   80100f30 <filedup>
  return fd;
8010506d:	83 c4 10             	add    $0x10,%esp
}
80105070:	8d 65 f8             	lea    -0x8(%ebp),%esp
80105073:	89 d8                	mov    %ebx,%eax
80105075:	5b                   	pop    %ebx
80105076:	5e                   	pop    %esi
80105077:	5d                   	pop    %ebp
80105078:	c3                   	ret
80105079:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80105080 <sys_read>:
{
80105080:	55                   	push   %ebp
80105081:	89 e5                	mov    %esp,%ebp
80105083:	56                   	push   %esi
80105084:	53                   	push   %ebx
  if(argint(n, &fd) < 0)
80105085:	8d 5d f4             	lea    -0xc(%ebp),%ebx
{
80105088:	83 ec 18             	sub    $0x18,%esp
  if(argint(n, &fd) < 0)
8010508b:	53                   	push   %ebx
8010508c:	6a 00                	push   $0x0
8010508e:	e8 3d fc ff ff       	call   80104cd0 <argint>
80105093:	83 c4 10             	add    $0x10,%esp
80105096:	85 c0                	test   %eax,%eax
80105098:	78 5e                	js     801050f8 <sys_read+0x78>
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == 0)
8010509a:	83 7d f4 0f          	cmpl   $0xf,-0xc(%ebp)
8010509e:	77 58                	ja     801050f8 <sys_read+0x78>
801050a0:	e8 7b eb ff ff       	call   80103c20 <myproc>
801050a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
801050a8:	8b 74 90 28          	mov    0x28(%eax,%edx,4),%esi
801050ac:	85 f6                	test   %esi,%esi
801050ae:	74 48                	je     801050f8 <sys_read+0x78>
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argptr(1, &p, n) < 0)
801050b0:	83 ec 08             	sub    $0x8,%esp
801050b3:	8d 45 f0             	lea    -0x10(%ebp),%eax
801050b6:	50                   	push   %eax
801050b7:	6a 02                	push   $0x2
801050b9:	e8 12 fc ff ff       	call   80104cd0 <argint>
801050be:	83 c4 10             	add    $0x10,%esp
801050c1:	85 c0                	test   %eax,%eax
801050c3:	78 33                	js     801050f8 <sys_read+0x78>
801050c5:	83 ec 04             	sub    $0x4,%esp
801050c8:	ff 75 f0             	push   -0x10(%ebp)
801050cb:	53                   	push   %ebx
801050cc:	6a 01                	push   $0x1
801050ce:	e8 4d fc ff ff       	call   80104d20 <argptr>
801050d3:	83 c4 10             	add    $0x10,%esp
801050d6:	85 c0                	test   %eax,%eax
801050d8:	78 1e                	js     801050f8 <sys_read+0x78>
  return fileread(f, p, n);
801050da:	83 ec 04             	sub    $0x4,%esp
801050dd:	ff 75 f0             	push   -0x10(%ebp)
801050e0:	ff 75 f4             	push   -0xc(%ebp)
801050e3:	56                   	push   %esi
801050e4:	e8 c7 bf ff ff       	call   801010b0 <fileread>
801050e9:	83 c4 10             	add    $0x10,%esp
}
801050ec:	8d 65 f8             	lea    -0x8(%ebp),%esp
801050ef:	5b                   	pop    %ebx
801050f0:	5e                   	pop    %esi
801050f1:	5d                   	pop    %ebp
801050f2:	c3                   	ret
801050f3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    return -1;
801050f8:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
801050fd:	eb ed                	jmp    801050ec <sys_read+0x6c>
801050ff:	90                   	nop

80105100 <sys_write>:
{
80105100:	55                   	push   %ebp
80105101:	89 e5                	mov    %esp,%ebp
80105103:	56                   	push   %esi
80105104:	53                   	push   %ebx
  if(argint(n, &fd) < 0)
80105105:	8d 5d f4             	lea    -0xc(%ebp),%ebx
{
80105108:	83 ec 18             	sub    $0x18,%esp
  if(argint(n, &fd) < 0)
8010510b:	53                   	push   %ebx
8010510c:	6a 00                	push   $0x0
8010510e:	e8 bd fb ff ff       	call   80104cd0 <argint>
80105113:	83 c4 10             	add    $0x10,%esp
80105116:	85 c0                	test   %eax,%eax
80105118:	78 5e                	js     80105178 <sys_write+0x78>
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == 0)
8010511a:	83 7d f4 0f          	cmpl   $0xf,-0xc(%ebp)
8010511e:	77 58                	ja     80105178 <sys_write+0x78>
80105120:	e8 fb ea ff ff       	call   80103c20 <myproc>
80105125:	8b 55 f4             	mov    -0xc(%ebp),%edx
80105128:	8b 74 90 28          	mov    0x28(%eax,%edx,4),%esi
8010512c:	85 f6                	test   %esi,%esi
8010512e:	74 48                	je     80105178 <sys_write+0x78>
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argptr(1, &p, n) < 0)
80105130:	83 ec 08             	sub    $0x8,%esp
80105133:	8d 45 f0             	lea    -0x10(%ebp),%eax
80105136:	50                   	push   %eax
80105137:	6a 02                	push   $0x2
80105139:	e8 92 fb ff ff       	call   80104cd0 <argint>
8010513e:	83 c4 10             	add    $0x10,%esp
80105141:	85 c0                	test   %eax,%eax
80105143:	78 33                	js     80105178 <sys_write+0x78>
80105145:	83 ec 04             	sub    $0x4,%esp
80105148:	ff 75 f0             	push   -0x10(%ebp)
8010514b:	53                   	push   %ebx
8010514c:	6a 01                	push   $0x1
8010514e:	e8 cd fb ff ff       	call   80104d20 <argptr>
80105153:	83 c4 10             	add    $0x10,%esp
80105156:	85 c0                	test   %eax,%eax
80105158:	78 1e                	js     80105178 <sys_write+0x78>
  return filewrite(f, p, n);
8010515a:	83 ec 04             	sub    $0x4,%esp
8010515d:	ff 75 f0             	push   -0x10(%ebp)
80105160:	ff 75 f4             	push   -0xc(%ebp)
80105163:	56                   	push   %esi
80105164:	e8 d7 bf ff ff       	call   80101140 <filewrite>
80105169:	83 c4 10             	add    $0x10,%esp
}
8010516c:	8d 65 f8             	lea    -0x8(%ebp),%esp
8010516f:	5b                   	pop    %ebx
80105170:	5e                   	pop    %esi
80105171:	5d                   	pop    %ebp
80105172:	c3                   	ret
80105173:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    return -1;
80105178:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
8010517d:	eb ed                	jmp    8010516c <sys_write+0x6c>
8010517f:	90                   	nop

80105180 <sys_close>:
{
80105180:	55                   	push   %ebp
80105181:	89 e5                	mov    %esp,%ebp
80105183:	56                   	push   %esi
80105184:	53                   	push   %ebx
  if(argint(n, &fd) < 0)
80105185:	8d 45 f4             	lea    -0xc(%ebp),%eax
{
80105188:	83 ec 18             	sub    $0x18,%esp
  if(argint(n, &fd) < 0)
8010518b:	50                   	push   %eax
8010518c:	6a 00                	push   $0x0
8010518e:	e8 3d fb ff ff       	call   80104cd0 <argint>
80105193:	83 c4 10             	add    $0x10,%esp
80105196:	85 c0                	test   %eax,%eax
80105198:	78 3e                	js     801051d8 <sys_close+0x58>
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == 0)
8010519a:	83 7d f4 0f          	cmpl   $0xf,-0xc(%ebp)
8010519e:	77 38                	ja     801051d8 <sys_close+0x58>
801051a0:	e8 7b ea ff ff       	call   80103c20 <myproc>
801051a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
801051a8:	8d 5a 08             	lea    0x8(%edx),%ebx
801051ab:	8b 74 98 08          	mov    0x8(%eax,%ebx,4),%esi
801051af:	85 f6                	test   %esi,%esi
801051b1:	74 25                	je     801051d8 <sys_close+0x58>
  myproc()->ofile[fd] = 0;
801051b3:	e8 68 ea ff ff       	call   80103c20 <myproc>
  fileclose(f);
801051b8:	83 ec 0c             	sub    $0xc,%esp
  myproc()->ofile[fd] = 0;
801051bb:	c7 44 98 08 00 00 00 	movl   $0x0,0x8(%eax,%ebx,4)
801051c2:	00 
  fileclose(f);
801051c3:	56                   	push   %esi
801051c4:	e8 b7 bd ff ff       	call   80100f80 <fileclose>
  return 0;
801051c9:	83 c4 10             	add    $0x10,%esp
801051cc:	31 c0                	xor    %eax,%eax
}
801051ce:	8d 65 f8             	lea    -0x8(%ebp),%esp
801051d1:	5b                   	pop    %ebx
801051d2:	5e                   	pop    %esi
801051d3:	5d                   	pop    %ebp
801051d4:	c3                   	ret
801051d5:	8d 76 00             	lea    0x0(%esi),%esi
    return -1;
801051d8:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
801051dd:	eb ef                	jmp    801051ce <sys_close+0x4e>
801051df:	90                   	nop

801051e0 <sys_fstat>:
{
801051e0:	55                   	push   %ebp
801051e1:	89 e5                	mov    %esp,%ebp
801051e3:	56                   	push   %esi
801051e4:	53                   	push   %ebx
  if(argint(n, &fd) < 0)
801051e5:	8d 5d f4             	lea    -0xc(%ebp),%ebx
{
801051e8:	83 ec 18             	sub    $0x18,%esp
  if(argint(n, &fd) < 0)
801051eb:	53                   	push   %ebx
801051ec:	6a 00                	push   $0x0
801051ee:	e8 dd fa ff ff       	call   80104cd0 <argint>
801051f3:	83 c4 10             	add    $0x10,%esp
801051f6:	85 c0                	test   %eax,%eax
801051f8:	78 46                	js     80105240 <sys_fstat+0x60>
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == 0)
801051fa:	83 7d f4 0f          	cmpl   $0xf,-0xc(%ebp)
801051fe:	77 40                	ja     80105240 <sys_fstat+0x60>
80105200:	e8 1b ea ff ff       	call   80103c20 <myproc>
80105205:	8b 55 f4             	mov    -0xc(%ebp),%edx
80105208:	8b 74 90 28          	mov    0x28(%eax,%edx,4),%esi
8010520c:	85 f6                	test   %esi,%esi
8010520e:	74 30                	je     80105240 <sys_fstat+0x60>
  if(argfd(0, 0, &f) < 0 || argptr(1, (void*)&st, sizeof(*st)) < 0)
80105210:	83 ec 04             	sub    $0x4,%esp
80105213:	6a 14                	push   $0x14
80105215:	53                   	push   %ebx
80105216:	6a 01                	push   $0x1
80105218:	e8 03 fb ff ff       	call   80104d20 <argptr>
8010521d:	83 c4 10             	add    $0x10,%esp
80105220:	85 c0                	test   %eax,%eax
80105222:	78 1c                	js     80105240 <sys_fstat+0x60>
  return filestat(f, st);
80105224:	83 ec 08             	sub    $0x8,%esp
80105227:	ff 75 f4             	push   -0xc(%ebp)
8010522a:	56                   	push   %esi
8010522b:	e8 30 be ff ff       	call   80101060 <filestat>
80105230:	83 c4 10             	add    $0x10,%esp
}
80105233:	8d 65 f8             	lea    -0x8(%ebp),%esp
80105236:	5b                   	pop    %ebx
80105237:	5e                   	pop    %esi
80105238:	5d                   	pop    %ebp
80105239:	c3                   	ret
8010523a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return -1;
80105240:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80105245:	eb ec                	jmp    80105233 <sys_fstat+0x53>
80105247:	90                   	nop
80105248:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010524f:	00 

80105250 <sys_link>:
{
80105250:	55                   	push   %ebp
80105251:	89 e5                	mov    %esp,%ebp
80105253:	57                   	push   %edi
80105254:	56                   	push   %esi
  if(argstr(0, &old) < 0 || argstr(1, &new) < 0)
80105255:	8d 45 d4             	lea    -0x2c(%ebp),%eax
{
80105258:	53                   	push   %ebx
80105259:	83 ec 34             	sub    $0x34,%esp
  if(argstr(0, &old) < 0 || argstr(1, &new) < 0)
8010525c:	50                   	push   %eax
8010525d:	6a 00                	push   $0x0
8010525f:	e8 2c fb ff ff       	call   80104d90 <argstr>
80105264:	83 c4 10             	add    $0x10,%esp
80105267:	85 c0                	test   %eax,%eax
80105269:	0f 88 fb 00 00 00    	js     8010536a <sys_link+0x11a>
8010526f:	83 ec 08             	sub    $0x8,%esp
80105272:	8d 45 d0             	lea    -0x30(%ebp),%eax
80105275:	50                   	push   %eax
80105276:	6a 01                	push   $0x1
80105278:	e8 13 fb ff ff       	call   80104d90 <argstr>
8010527d:	83 c4 10             	add    $0x10,%esp
80105280:	85 c0                	test   %eax,%eax
80105282:	0f 88 e2 00 00 00    	js     8010536a <sys_link+0x11a>
  begin_op();
80105288:	e8 53 dd ff ff       	call   80102fe0 <begin_op>
  if((ip = namei(old)) == 0){
8010528d:	83 ec 0c             	sub    $0xc,%esp
80105290:	ff 75 d4             	push   -0x2c(%ebp)
80105293:	e8 e8 cf ff ff       	call   80102280 <namei>
80105298:	83 c4 10             	add    $0x10,%esp
8010529b:	89 c3                	mov    %eax,%ebx
8010529d:	85 c0                	test   %eax,%eax
8010529f:	0f 84 df 00 00 00    	je     80105384 <sys_link+0x134>
  ilock(ip);
801052a5:	83 ec 0c             	sub    $0xc,%esp
801052a8:	50                   	push   %eax
801052a9:	e8 92 c6 ff ff       	call   80101940 <ilock>
  if(ip->type == T_DIR){
801052ae:	83 c4 10             	add    $0x10,%esp
801052b1:	66 83 7b 50 01       	cmpw   $0x1,0x50(%ebx)
801052b6:	0f 84 b5 00 00 00    	je     80105371 <sys_link+0x121>
  iupdate(ip);
801052bc:	83 ec 0c             	sub    $0xc,%esp
  ip->nlink++;
801052bf:	66 83 43 56 01       	addw   $0x1,0x56(%ebx)
  if((dp = nameiparent(new, name)) == 0)
801052c4:	8d 7d da             	lea    -0x26(%ebp),%edi
  iupdate(ip);
801052c7:	53                   	push   %ebx
801052c8:	e8 a3 c5 ff ff       	call   80101870 <iupdate>
  iunlock(ip);
801052cd:	89 1c 24             	mov    %ebx,(%esp)
801052d0:	e8 6b c7 ff ff       	call   80101a40 <iunlock>
  if((dp = nameiparent(new, name)) == 0)
801052d5:	58                   	pop    %eax
801052d6:	5a                   	pop    %edx
801052d7:	57                   	push   %edi
801052d8:	ff 75 d0             	push   -0x30(%ebp)
801052db:	e8 c0 cf ff ff       	call   801022a0 <nameiparent>
801052e0:	83 c4 10             	add    $0x10,%esp
801052e3:	89 c6                	mov    %eax,%esi
801052e5:	85 c0                	test   %eax,%eax
801052e7:	74 5b                	je     80105344 <sys_link+0xf4>
  ilock(dp);
801052e9:	83 ec 0c             	sub    $0xc,%esp
801052ec:	50                   	push   %eax
801052ed:	e8 4e c6 ff ff       	call   80101940 <ilock>
  if(dp->dev != ip->dev || dirlink(dp, name, ip->inum) < 0){
801052f2:	8b 03                	mov    (%ebx),%eax
801052f4:	83 c4 10             	add    $0x10,%esp
801052f7:	39 06                	cmp    %eax,(%esi)
801052f9:	75 3d                	jne    80105338 <sys_link+0xe8>
801052fb:	83 ec 04             	sub    $0x4,%esp
801052fe:	ff 73 04             	push   0x4(%ebx)
80105301:	57                   	push   %edi
80105302:	56                   	push   %esi
80105303:	e8 b8 ce ff ff       	call   801021c0 <dirlink>
80105308:	83 c4 10             	add    $0x10,%esp
8010530b:	85 c0                	test   %eax,%eax
8010530d:	78 29                	js     80105338 <sys_link+0xe8>
  iunlockput(dp);
8010530f:	83 ec 0c             	sub    $0xc,%esp
80105312:	56                   	push   %esi
80105313:	e8 e8 c8 ff ff       	call   80101c00 <iunlockput>
  iput(ip);
80105318:	89 1c 24             	mov    %ebx,(%esp)
8010531b:	e8 70 c7 ff ff       	call   80101a90 <iput>
  end_op();
80105320:	e8 2b dd ff ff       	call   80103050 <end_op>
  return 0;
80105325:	83 c4 10             	add    $0x10,%esp
80105328:	31 c0                	xor    %eax,%eax
}
8010532a:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010532d:	5b                   	pop    %ebx
8010532e:	5e                   	pop    %esi
8010532f:	5f                   	pop    %edi
80105330:	5d                   	pop    %ebp
80105331:	c3                   	ret
80105332:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    iunlockput(dp);
80105338:	83 ec 0c             	sub    $0xc,%esp
8010533b:	56                   	push   %esi
8010533c:	e8 bf c8 ff ff       	call   80101c00 <iunlockput>
    goto bad;
80105341:	83 c4 10             	add    $0x10,%esp
  ilock(ip);
80105344:	83 ec 0c             	sub    $0xc,%esp
80105347:	53                   	push   %ebx
80105348:	e8 f3 c5 ff ff       	call   80101940 <ilock>
  ip->nlink--;
8010534d:	66 83 6b 56 01       	subw   $0x1,0x56(%ebx)
  iupdate(ip);
80105352:	89 1c 24             	mov    %ebx,(%esp)
80105355:	e8 16 c5 ff ff       	call   80101870 <iupdate>
  iunlockput(ip);
8010535a:	89 1c 24             	mov    %ebx,(%esp)
8010535d:	e8 9e c8 ff ff       	call   80101c00 <iunlockput>
  end_op();
80105362:	e8 e9 dc ff ff       	call   80103050 <end_op>
  return -1;
80105367:	83 c4 10             	add    $0x10,%esp
    return -1;
8010536a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
8010536f:	eb b9                	jmp    8010532a <sys_link+0xda>
    iunlockput(ip);
80105371:	83 ec 0c             	sub    $0xc,%esp
80105374:	53                   	push   %ebx
80105375:	e8 86 c8 ff ff       	call   80101c00 <iunlockput>
    end_op();
8010537a:	e8 d1 dc ff ff       	call   80103050 <end_op>
    return -1;
8010537f:	83 c4 10             	add    $0x10,%esp
80105382:	eb e6                	jmp    8010536a <sys_link+0x11a>
    end_op();
80105384:	e8 c7 dc ff ff       	call   80103050 <end_op>
    return -1;
80105389:	eb df                	jmp    8010536a <sys_link+0x11a>
8010538b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80105390 <sys_unlink>:
{
80105390:	55                   	push   %ebp
80105391:	89 e5                	mov    %esp,%ebp
80105393:	57                   	push   %edi
80105394:	56                   	push   %esi
  if(argstr(0, &path) < 0)
80105395:	8d 45 c0             	lea    -0x40(%ebp),%eax
{
80105398:	53                   	push   %ebx
80105399:	83 ec 54             	sub    $0x54,%esp
  if(argstr(0, &path) < 0)
8010539c:	50                   	push   %eax
8010539d:	6a 00                	push   $0x0
8010539f:	e8 ec f9 ff ff       	call   80104d90 <argstr>
801053a4:	83 c4 10             	add    $0x10,%esp
801053a7:	85 c0                	test   %eax,%eax
801053a9:	0f 88 54 01 00 00    	js     80105503 <sys_unlink+0x173>
  begin_op();
801053af:	e8 2c dc ff ff       	call   80102fe0 <begin_op>
  if((dp = nameiparent(path, name)) == 0){
801053b4:	8d 5d ca             	lea    -0x36(%ebp),%ebx
801053b7:	83 ec 08             	sub    $0x8,%esp
801053ba:	53                   	push   %ebx
801053bb:	ff 75 c0             	push   -0x40(%ebp)
801053be:	e8 dd ce ff ff       	call   801022a0 <nameiparent>
801053c3:	83 c4 10             	add    $0x10,%esp
801053c6:	89 45 b4             	mov    %eax,-0x4c(%ebp)
801053c9:	85 c0                	test   %eax,%eax
801053cb:	0f 84 58 01 00 00    	je     80105529 <sys_unlink+0x199>
  ilock(dp);
801053d1:	8b 7d b4             	mov    -0x4c(%ebp),%edi
801053d4:	83 ec 0c             	sub    $0xc,%esp
801053d7:	57                   	push   %edi
801053d8:	e8 63 c5 ff ff       	call   80101940 <ilock>
  if(namecmp(name, ".") == 0 || namecmp(name, "..") == 0)
801053dd:	58                   	pop    %eax
801053de:	5a                   	pop    %edx
801053df:	68 ed 78 10 80       	push   $0x801078ed
801053e4:	53                   	push   %ebx
801053e5:	e8 b6 ca ff ff       	call   80101ea0 <namecmp>
801053ea:	83 c4 10             	add    $0x10,%esp
801053ed:	85 c0                	test   %eax,%eax
801053ef:	0f 84 fb 00 00 00    	je     801054f0 <sys_unlink+0x160>
801053f5:	83 ec 08             	sub    $0x8,%esp
801053f8:	68 ec 78 10 80       	push   $0x801078ec
801053fd:	53                   	push   %ebx
801053fe:	e8 9d ca ff ff       	call   80101ea0 <namecmp>
80105403:	83 c4 10             	add    $0x10,%esp
80105406:	85 c0                	test   %eax,%eax
80105408:	0f 84 e2 00 00 00    	je     801054f0 <sys_unlink+0x160>
  if((ip = dirlookup(dp, name, &off)) == 0)
8010540e:	83 ec 04             	sub    $0x4,%esp
80105411:	8d 45 c4             	lea    -0x3c(%ebp),%eax
80105414:	50                   	push   %eax
80105415:	53                   	push   %ebx
80105416:	57                   	push   %edi
80105417:	e8 a4 ca ff ff       	call   80101ec0 <dirlookup>
8010541c:	83 c4 10             	add    $0x10,%esp
8010541f:	89 c3                	mov    %eax,%ebx
80105421:	85 c0                	test   %eax,%eax
80105423:	0f 84 c7 00 00 00    	je     801054f0 <sys_unlink+0x160>
  ilock(ip);
80105429:	83 ec 0c             	sub    $0xc,%esp
8010542c:	50                   	push   %eax
8010542d:	e8 0e c5 ff ff       	call   80101940 <ilock>
  if(ip->nlink < 1)
80105432:	83 c4 10             	add    $0x10,%esp
80105435:	66 83 7b 56 00       	cmpw   $0x0,0x56(%ebx)
8010543a:	0f 8e fd 00 00 00    	jle    8010553d <sys_unlink+0x1ad>
  if(ip->type == T_DIR && !isdirempty(ip)){
80105440:	8d 7d d8             	lea    -0x28(%ebp),%edi
80105443:	66 83 7b 50 01       	cmpw   $0x1,0x50(%ebx)
80105448:	74 66                	je     801054b0 <sys_unlink+0x120>
  memset(&de, 0, sizeof(de));
8010544a:	83 ec 04             	sub    $0x4,%esp
8010544d:	6a 10                	push   $0x10
8010544f:	6a 00                	push   $0x0
80105451:	57                   	push   %edi
80105452:	e8 a9 f5 ff ff       	call   80104a00 <memset>
  if(writei(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
80105457:	6a 10                	push   $0x10
80105459:	ff 75 c4             	push   -0x3c(%ebp)
8010545c:	57                   	push   %edi
8010545d:	ff 75 b4             	push   -0x4c(%ebp)
80105460:	e8 1b c9 ff ff       	call   80101d80 <writei>
80105465:	83 c4 20             	add    $0x20,%esp
80105468:	83 f8 10             	cmp    $0x10,%eax
8010546b:	0f 85 d9 00 00 00    	jne    8010554a <sys_unlink+0x1ba>
  if(ip->type == T_DIR){
80105471:	66 83 7b 50 01       	cmpw   $0x1,0x50(%ebx)
80105476:	0f 84 94 00 00 00    	je     80105510 <sys_unlink+0x180>
  iunlockput(dp);
8010547c:	83 ec 0c             	sub    $0xc,%esp
8010547f:	ff 75 b4             	push   -0x4c(%ebp)
80105482:	e8 79 c7 ff ff       	call   80101c00 <iunlockput>
  ip->nlink--;
80105487:	66 83 6b 56 01       	subw   $0x1,0x56(%ebx)
  iupdate(ip);
8010548c:	89 1c 24             	mov    %ebx,(%esp)
8010548f:	e8 dc c3 ff ff       	call   80101870 <iupdate>
  iunlockput(ip);
80105494:	89 1c 24             	mov    %ebx,(%esp)
80105497:	e8 64 c7 ff ff       	call   80101c00 <iunlockput>
  end_op();
8010549c:	e8 af db ff ff       	call   80103050 <end_op>
  return 0;
801054a1:	83 c4 10             	add    $0x10,%esp
801054a4:	31 c0                	xor    %eax,%eax
}
801054a6:	8d 65 f4             	lea    -0xc(%ebp),%esp
801054a9:	5b                   	pop    %ebx
801054aa:	5e                   	pop    %esi
801054ab:	5f                   	pop    %edi
801054ac:	5d                   	pop    %ebp
801054ad:	c3                   	ret
801054ae:	66 90                	xchg   %ax,%ax
  for(off=2*sizeof(de); off<dp->size; off+=sizeof(de)){
801054b0:	83 7b 58 20          	cmpl   $0x20,0x58(%ebx)
801054b4:	76 94                	jbe    8010544a <sys_unlink+0xba>
801054b6:	be 20 00 00 00       	mov    $0x20,%esi
801054bb:	eb 0b                	jmp    801054c8 <sys_unlink+0x138>
801054bd:	8d 76 00             	lea    0x0(%esi),%esi
801054c0:	83 c6 10             	add    $0x10,%esi
801054c3:	3b 73 58             	cmp    0x58(%ebx),%esi
801054c6:	73 82                	jae    8010544a <sys_unlink+0xba>
    if(readi(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
801054c8:	6a 10                	push   $0x10
801054ca:	56                   	push   %esi
801054cb:	57                   	push   %edi
801054cc:	53                   	push   %ebx
801054cd:	e8 ae c7 ff ff       	call   80101c80 <readi>
801054d2:	83 c4 10             	add    $0x10,%esp
801054d5:	83 f8 10             	cmp    $0x10,%eax
801054d8:	75 56                	jne    80105530 <sys_unlink+0x1a0>
    if(de.inum != 0)
801054da:	66 83 7d d8 00       	cmpw   $0x0,-0x28(%ebp)
801054df:	74 df                	je     801054c0 <sys_unlink+0x130>
    iunlockput(ip);
801054e1:	83 ec 0c             	sub    $0xc,%esp
801054e4:	53                   	push   %ebx
801054e5:	e8 16 c7 ff ff       	call   80101c00 <iunlockput>
    goto bad;
801054ea:	83 c4 10             	add    $0x10,%esp
801054ed:	8d 76 00             	lea    0x0(%esi),%esi
  iunlockput(dp);
801054f0:	83 ec 0c             	sub    $0xc,%esp
801054f3:	ff 75 b4             	push   -0x4c(%ebp)
801054f6:	e8 05 c7 ff ff       	call   80101c00 <iunlockput>
  end_op();
801054fb:	e8 50 db ff ff       	call   80103050 <end_op>
  return -1;
80105500:	83 c4 10             	add    $0x10,%esp
    return -1;
80105503:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80105508:	eb 9c                	jmp    801054a6 <sys_unlink+0x116>
8010550a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    dp->nlink--;
80105510:	8b 45 b4             	mov    -0x4c(%ebp),%eax
    iupdate(dp);
80105513:	83 ec 0c             	sub    $0xc,%esp
    dp->nlink--;
80105516:	66 83 68 56 01       	subw   $0x1,0x56(%eax)
    iupdate(dp);
8010551b:	50                   	push   %eax
8010551c:	e8 4f c3 ff ff       	call   80101870 <iupdate>
80105521:	83 c4 10             	add    $0x10,%esp
80105524:	e9 53 ff ff ff       	jmp    8010547c <sys_unlink+0xec>
    end_op();
80105529:	e8 22 db ff ff       	call   80103050 <end_op>
    return -1;
8010552e:	eb d3                	jmp    80105503 <sys_unlink+0x173>
      panic("isdirempty: readi");
80105530:	83 ec 0c             	sub    $0xc,%esp
80105533:	68 11 79 10 80       	push   $0x80107911
80105538:	e8 63 ae ff ff       	call   801003a0 <panic>
    panic("unlink: nlink < 1");
8010553d:	83 ec 0c             	sub    $0xc,%esp
80105540:	68 ff 78 10 80       	push   $0x801078ff
80105545:	e8 56 ae ff ff       	call   801003a0 <panic>
    panic("unlink: writei");
8010554a:	83 ec 0c             	sub    $0xc,%esp
8010554d:	68 23 79 10 80       	push   $0x80107923
80105552:	e8 49 ae ff ff       	call   801003a0 <panic>
80105557:	90                   	nop
80105558:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010555f:	00 

80105560 <sys_open>:

int
sys_open(void)
{
80105560:	55                   	push   %ebp
80105561:	89 e5                	mov    %esp,%ebp
80105563:	57                   	push   %edi
80105564:	56                   	push   %esi
  char *path;
  int fd, omode;
  struct file *f;
  struct inode *ip;

  if(argstr(0, &path) < 0 || argint(1, &omode) < 0)
80105565:	8d 45 e0             	lea    -0x20(%ebp),%eax
{
80105568:	53                   	push   %ebx
80105569:	83 ec 24             	sub    $0x24,%esp
  if(argstr(0, &path) < 0 || argint(1, &omode) < 0)
8010556c:	50                   	push   %eax
8010556d:	6a 00                	push   $0x0
8010556f:	e8 1c f8 ff ff       	call   80104d90 <argstr>
80105574:	83 c4 10             	add    $0x10,%esp
80105577:	85 c0                	test   %eax,%eax
80105579:	0f 88 8e 00 00 00    	js     8010560d <sys_open+0xad>
8010557f:	83 ec 08             	sub    $0x8,%esp
80105582:	8d 45 e4             	lea    -0x1c(%ebp),%eax
80105585:	50                   	push   %eax
80105586:	6a 01                	push   $0x1
80105588:	e8 43 f7 ff ff       	call   80104cd0 <argint>
8010558d:	83 c4 10             	add    $0x10,%esp
80105590:	85 c0                	test   %eax,%eax
80105592:	78 79                	js     8010560d <sys_open+0xad>
    return -1;

  begin_op();
80105594:	e8 47 da ff ff       	call   80102fe0 <begin_op>

  if(omode & O_CREATE){
    ip = create(path, T_FILE, 0, 0);
80105599:	8b 45 e0             	mov    -0x20(%ebp),%eax
  if(omode & O_CREATE){
8010559c:	f6 45 e5 02          	testb  $0x2,-0x1b(%ebp)
801055a0:	75 76                	jne    80105618 <sys_open+0xb8>
    if(ip == 0){
      end_op();
      return -1;
    }
  } else {
    if((ip = namei(path)) == 0){
801055a2:	83 ec 0c             	sub    $0xc,%esp
801055a5:	50                   	push   %eax
801055a6:	e8 d5 cc ff ff       	call   80102280 <namei>
801055ab:	83 c4 10             	add    $0x10,%esp
801055ae:	89 c7                	mov    %eax,%edi
801055b0:	85 c0                	test   %eax,%eax
801055b2:	74 7e                	je     80105632 <sys_open+0xd2>
      end_op();
      return -1;
    }
    ilock(ip);
801055b4:	83 ec 0c             	sub    $0xc,%esp
801055b7:	50                   	push   %eax
801055b8:	e8 83 c3 ff ff       	call   80101940 <ilock>
    if(ip->type == T_DIR && omode != O_RDONLY){
801055bd:	83 c4 10             	add    $0x10,%esp
801055c0:	66 83 7f 50 01       	cmpw   $0x1,0x50(%edi)
801055c5:	0f 84 bd 00 00 00    	je     80105688 <sys_open+0x128>
      end_op();
      return -1;
    }
  }

  if((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0){
801055cb:	e8 f0 b8 ff ff       	call   80100ec0 <filealloc>
801055d0:	89 c6                	mov    %eax,%esi
801055d2:	85 c0                	test   %eax,%eax
801055d4:	74 26                	je     801055fc <sys_open+0x9c>
  struct proc *curproc = myproc();
801055d6:	e8 45 e6 ff ff       	call   80103c20 <myproc>
  for(fd = 0; fd < NOFILE; fd++){
801055db:	31 db                	xor    %ebx,%ebx
801055dd:	8d 76 00             	lea    0x0(%esi),%esi
    if(curproc->ofile[fd] == 0){
801055e0:	8b 54 98 28          	mov    0x28(%eax,%ebx,4),%edx
801055e4:	85 d2                	test   %edx,%edx
801055e6:	74 58                	je     80105640 <sys_open+0xe0>
  for(fd = 0; fd < NOFILE; fd++){
801055e8:	83 c3 01             	add    $0x1,%ebx
801055eb:	83 fb 10             	cmp    $0x10,%ebx
801055ee:	75 f0                	jne    801055e0 <sys_open+0x80>
    if(f)
      fileclose(f);
801055f0:	83 ec 0c             	sub    $0xc,%esp
801055f3:	56                   	push   %esi
801055f4:	e8 87 b9 ff ff       	call   80100f80 <fileclose>
801055f9:	83 c4 10             	add    $0x10,%esp
    iunlockput(ip);
801055fc:	83 ec 0c             	sub    $0xc,%esp
801055ff:	57                   	push   %edi
80105600:	e8 fb c5 ff ff       	call   80101c00 <iunlockput>
    end_op();
80105605:	e8 46 da ff ff       	call   80103050 <end_op>
    return -1;
8010560a:	83 c4 10             	add    $0x10,%esp
    return -1;
8010560d:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
80105612:	eb 65                	jmp    80105679 <sys_open+0x119>
80105614:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    ip = create(path, T_FILE, 0, 0);
80105618:	83 ec 0c             	sub    $0xc,%esp
8010561b:	31 c9                	xor    %ecx,%ecx
8010561d:	ba 02 00 00 00       	mov    $0x2,%edx
80105622:	6a 00                	push   $0x0
80105624:	e8 57 f8 ff ff       	call   80104e80 <create>
    if(ip == 0){
80105629:	83 c4 10             	add    $0x10,%esp
    ip = create(path, T_FILE, 0, 0);
8010562c:	89 c7                	mov    %eax,%edi
    if(ip == 0){
8010562e:	85 c0                	test   %eax,%eax
80105630:	75 99                	jne    801055cb <sys_open+0x6b>
      end_op();
80105632:	e8 19 da ff ff       	call   80103050 <end_op>
      return -1;
80105637:	eb d4                	jmp    8010560d <sys_open+0xad>
80105639:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  }
  iunlock(ip);
80105640:	83 ec 0c             	sub    $0xc,%esp
      curproc->ofile[fd] = f;
80105643:	89 74 98 28          	mov    %esi,0x28(%eax,%ebx,4)
  iunlock(ip);
80105647:	57                   	push   %edi
80105648:	e8 f3 c3 ff ff       	call   80101a40 <iunlock>
  end_op();
8010564d:	e8 fe d9 ff ff       	call   80103050 <end_op>

  f->type = FD_INODE;
80105652:	c7 06 02 00 00 00    	movl   $0x2,(%esi)
  f->ip = ip;
  f->off = 0;
  f->readable = !(omode & O_WRONLY);
80105658:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
8010565b:	83 c4 10             	add    $0x10,%esp
  f->ip = ip;
8010565e:	89 7e 10             	mov    %edi,0x10(%esi)
  f->readable = !(omode & O_WRONLY);
80105661:	89 d0                	mov    %edx,%eax
  f->off = 0;
80105663:	c7 46 14 00 00 00 00 	movl   $0x0,0x14(%esi)
  f->readable = !(omode & O_WRONLY);
8010566a:	f7 d0                	not    %eax
8010566c:	83 e0 01             	and    $0x1,%eax
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
8010566f:	83 e2 03             	and    $0x3,%edx
  f->readable = !(omode & O_WRONLY);
80105672:	88 46 08             	mov    %al,0x8(%esi)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
80105675:	0f 95 46 09          	setne  0x9(%esi)
  return fd;
}
80105679:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010567c:	89 d8                	mov    %ebx,%eax
8010567e:	5b                   	pop    %ebx
8010567f:	5e                   	pop    %esi
80105680:	5f                   	pop    %edi
80105681:	5d                   	pop    %ebp
80105682:	c3                   	ret
80105683:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    if(ip->type == T_DIR && omode != O_RDONLY){
80105688:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
8010568b:	85 c9                	test   %ecx,%ecx
8010568d:	0f 84 38 ff ff ff    	je     801055cb <sys_open+0x6b>
80105693:	e9 64 ff ff ff       	jmp    801055fc <sys_open+0x9c>
80105698:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010569f:	00 

801056a0 <sys_mkdir>:

int
sys_mkdir(void)
{
801056a0:	55                   	push   %ebp
801056a1:	89 e5                	mov    %esp,%ebp
801056a3:	83 ec 18             	sub    $0x18,%esp
  char *path;
  struct inode *ip;

  begin_op();
801056a6:	e8 35 d9 ff ff       	call   80102fe0 <begin_op>
  if(argstr(0, &path) < 0 || (ip = create(path, T_DIR, 0, 0)) == 0){
801056ab:	83 ec 08             	sub    $0x8,%esp
801056ae:	8d 45 f4             	lea    -0xc(%ebp),%eax
801056b1:	50                   	push   %eax
801056b2:	6a 00                	push   $0x0
801056b4:	e8 d7 f6 ff ff       	call   80104d90 <argstr>
801056b9:	83 c4 10             	add    $0x10,%esp
801056bc:	85 c0                	test   %eax,%eax
801056be:	78 30                	js     801056f0 <sys_mkdir+0x50>
801056c0:	83 ec 0c             	sub    $0xc,%esp
801056c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
801056c6:	31 c9                	xor    %ecx,%ecx
801056c8:	ba 01 00 00 00       	mov    $0x1,%edx
801056cd:	6a 00                	push   $0x0
801056cf:	e8 ac f7 ff ff       	call   80104e80 <create>
801056d4:	83 c4 10             	add    $0x10,%esp
801056d7:	85 c0                	test   %eax,%eax
801056d9:	74 15                	je     801056f0 <sys_mkdir+0x50>
    end_op();
    return -1;
  }
  iunlockput(ip);
801056db:	83 ec 0c             	sub    $0xc,%esp
801056de:	50                   	push   %eax
801056df:	e8 1c c5 ff ff       	call   80101c00 <iunlockput>
  end_op();
801056e4:	e8 67 d9 ff ff       	call   80103050 <end_op>
  return 0;
801056e9:	83 c4 10             	add    $0x10,%esp
801056ec:	31 c0                	xor    %eax,%eax
}
801056ee:	c9                   	leave
801056ef:	c3                   	ret
    end_op();
801056f0:	e8 5b d9 ff ff       	call   80103050 <end_op>
    return -1;
801056f5:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
801056fa:	c9                   	leave
801056fb:	c3                   	ret
801056fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80105700 <sys_mknod>:

int
sys_mknod(void)
{
80105700:	55                   	push   %ebp
80105701:	89 e5                	mov    %esp,%ebp
80105703:	83 ec 18             	sub    $0x18,%esp
  struct inode *ip;
  char *path;
  int major, minor;

  begin_op();
80105706:	e8 d5 d8 ff ff       	call   80102fe0 <begin_op>
  if((argstr(0, &path)) < 0 ||
8010570b:	83 ec 08             	sub    $0x8,%esp
8010570e:	8d 45 ec             	lea    -0x14(%ebp),%eax
80105711:	50                   	push   %eax
80105712:	6a 00                	push   $0x0
80105714:	e8 77 f6 ff ff       	call   80104d90 <argstr>
80105719:	83 c4 10             	add    $0x10,%esp
8010571c:	85 c0                	test   %eax,%eax
8010571e:	78 60                	js     80105780 <sys_mknod+0x80>
     argint(1, &major) < 0 ||
80105720:	83 ec 08             	sub    $0x8,%esp
80105723:	8d 45 f0             	lea    -0x10(%ebp),%eax
80105726:	50                   	push   %eax
80105727:	6a 01                	push   $0x1
80105729:	e8 a2 f5 ff ff       	call   80104cd0 <argint>
  if((argstr(0, &path)) < 0 ||
8010572e:	83 c4 10             	add    $0x10,%esp
80105731:	85 c0                	test   %eax,%eax
80105733:	78 4b                	js     80105780 <sys_mknod+0x80>
     argint(2, &minor) < 0 ||
80105735:	83 ec 08             	sub    $0x8,%esp
80105738:	8d 45 f4             	lea    -0xc(%ebp),%eax
8010573b:	50                   	push   %eax
8010573c:	6a 02                	push   $0x2
8010573e:	e8 8d f5 ff ff       	call   80104cd0 <argint>
     argint(1, &major) < 0 ||
80105743:	83 c4 10             	add    $0x10,%esp
80105746:	85 c0                	test   %eax,%eax
80105748:	78 36                	js     80105780 <sys_mknod+0x80>
     (ip = create(path, T_DEV, major, minor)) == 0){
8010574a:	0f bf 45 f4          	movswl -0xc(%ebp),%eax
8010574e:	83 ec 0c             	sub    $0xc,%esp
80105751:	0f bf 4d f0          	movswl -0x10(%ebp),%ecx
80105755:	ba 03 00 00 00       	mov    $0x3,%edx
8010575a:	50                   	push   %eax
8010575b:	8b 45 ec             	mov    -0x14(%ebp),%eax
8010575e:	e8 1d f7 ff ff       	call   80104e80 <create>
     argint(2, &minor) < 0 ||
80105763:	83 c4 10             	add    $0x10,%esp
80105766:	85 c0                	test   %eax,%eax
80105768:	74 16                	je     80105780 <sys_mknod+0x80>
    end_op();
    return -1;
  }
  iunlockput(ip);
8010576a:	83 ec 0c             	sub    $0xc,%esp
8010576d:	50                   	push   %eax
8010576e:	e8 8d c4 ff ff       	call   80101c00 <iunlockput>
  end_op();
80105773:	e8 d8 d8 ff ff       	call   80103050 <end_op>
  return 0;
80105778:	83 c4 10             	add    $0x10,%esp
8010577b:	31 c0                	xor    %eax,%eax
}
8010577d:	c9                   	leave
8010577e:	c3                   	ret
8010577f:	90                   	nop
    end_op();
80105780:	e8 cb d8 ff ff       	call   80103050 <end_op>
    return -1;
80105785:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
8010578a:	c9                   	leave
8010578b:	c3                   	ret
8010578c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80105790 <sys_chdir>:

int
sys_chdir(void)
{
80105790:	55                   	push   %ebp
80105791:	89 e5                	mov    %esp,%ebp
80105793:	56                   	push   %esi
80105794:	53                   	push   %ebx
80105795:	83 ec 10             	sub    $0x10,%esp
  char *path;
  struct inode *ip;
  struct proc *curproc = myproc();
80105798:	e8 83 e4 ff ff       	call   80103c20 <myproc>
8010579d:	89 c6                	mov    %eax,%esi
  
  begin_op();
8010579f:	e8 3c d8 ff ff       	call   80102fe0 <begin_op>
  if(argstr(0, &path) < 0 || (ip = namei(path)) == 0){
801057a4:	83 ec 08             	sub    $0x8,%esp
801057a7:	8d 45 f4             	lea    -0xc(%ebp),%eax
801057aa:	50                   	push   %eax
801057ab:	6a 00                	push   $0x0
801057ad:	e8 de f5 ff ff       	call   80104d90 <argstr>
801057b2:	83 c4 10             	add    $0x10,%esp
801057b5:	85 c0                	test   %eax,%eax
801057b7:	78 77                	js     80105830 <sys_chdir+0xa0>
801057b9:	83 ec 0c             	sub    $0xc,%esp
801057bc:	ff 75 f4             	push   -0xc(%ebp)
801057bf:	e8 bc ca ff ff       	call   80102280 <namei>
801057c4:	83 c4 10             	add    $0x10,%esp
801057c7:	89 c3                	mov    %eax,%ebx
801057c9:	85 c0                	test   %eax,%eax
801057cb:	74 63                	je     80105830 <sys_chdir+0xa0>
    end_op();
    return -1;
  }
  ilock(ip);
801057cd:	83 ec 0c             	sub    $0xc,%esp
801057d0:	50                   	push   %eax
801057d1:	e8 6a c1 ff ff       	call   80101940 <ilock>
  if(ip->type != T_DIR){
801057d6:	83 c4 10             	add    $0x10,%esp
801057d9:	66 83 7b 50 01       	cmpw   $0x1,0x50(%ebx)
801057de:	75 30                	jne    80105810 <sys_chdir+0x80>
    iunlockput(ip);
    end_op();
    return -1;
  }
  iunlock(ip);
801057e0:	83 ec 0c             	sub    $0xc,%esp
801057e3:	53                   	push   %ebx
801057e4:	e8 57 c2 ff ff       	call   80101a40 <iunlock>
  iput(curproc->cwd);
801057e9:	58                   	pop    %eax
801057ea:	ff 76 68             	push   0x68(%esi)
801057ed:	e8 9e c2 ff ff       	call   80101a90 <iput>
  end_op();
801057f2:	e8 59 d8 ff ff       	call   80103050 <end_op>
  curproc->cwd = ip;
801057f7:	89 5e 68             	mov    %ebx,0x68(%esi)
  return 0;
801057fa:	83 c4 10             	add    $0x10,%esp
801057fd:	31 c0                	xor    %eax,%eax
}
801057ff:	8d 65 f8             	lea    -0x8(%ebp),%esp
80105802:	5b                   	pop    %ebx
80105803:	5e                   	pop    %esi
80105804:	5d                   	pop    %ebp
80105805:	c3                   	ret
80105806:	66 90                	xchg   %ax,%ax
80105808:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010580f:	00 
    iunlockput(ip);
80105810:	83 ec 0c             	sub    $0xc,%esp
80105813:	53                   	push   %ebx
80105814:	e8 e7 c3 ff ff       	call   80101c00 <iunlockput>
    end_op();
80105819:	e8 32 d8 ff ff       	call   80103050 <end_op>
    return -1;
8010581e:	83 c4 10             	add    $0x10,%esp
    return -1;
80105821:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80105826:	eb d7                	jmp    801057ff <sys_chdir+0x6f>
80105828:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010582f:	00 
    end_op();
80105830:	e8 1b d8 ff ff       	call   80103050 <end_op>
    return -1;
80105835:	eb ea                	jmp    80105821 <sys_chdir+0x91>
80105837:	90                   	nop
80105838:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010583f:	00 

80105840 <sys_exec>:

int
sys_exec(void)
{
80105840:	55                   	push   %ebp
80105841:	89 e5                	mov    %esp,%ebp
80105843:	57                   	push   %edi
80105844:	56                   	push   %esi
  char *path, *argv[MAXARG];
  int i;
  uint uargv, uarg;

  if(argstr(0, &path) < 0 || argint(1, (int*)&uargv) < 0){
80105845:	8d 85 5c ff ff ff    	lea    -0xa4(%ebp),%eax
{
8010584b:	53                   	push   %ebx
8010584c:	81 ec a4 00 00 00    	sub    $0xa4,%esp
  if(argstr(0, &path) < 0 || argint(1, (int*)&uargv) < 0){
80105852:	50                   	push   %eax
80105853:	6a 00                	push   $0x0
80105855:	e8 36 f5 ff ff       	call   80104d90 <argstr>
8010585a:	83 c4 10             	add    $0x10,%esp
8010585d:	85 c0                	test   %eax,%eax
8010585f:	0f 88 85 00 00 00    	js     801058ea <sys_exec+0xaa>
80105865:	83 ec 08             	sub    $0x8,%esp
80105868:	8d 85 60 ff ff ff    	lea    -0xa0(%ebp),%eax
8010586e:	50                   	push   %eax
8010586f:	6a 01                	push   $0x1
80105871:	e8 5a f4 ff ff       	call   80104cd0 <argint>
80105876:	83 c4 10             	add    $0x10,%esp
80105879:	85 c0                	test   %eax,%eax
8010587b:	78 6d                	js     801058ea <sys_exec+0xaa>
    return -1;
  }
  memset(argv, 0, sizeof(argv));
8010587d:	83 ec 04             	sub    $0x4,%esp
80105880:	8d b5 68 ff ff ff    	lea    -0x98(%ebp),%esi
  for(i=0;; i++){
80105886:	31 db                	xor    %ebx,%ebx
  memset(argv, 0, sizeof(argv));
80105888:	68 80 00 00 00       	push   $0x80
8010588d:	6a 00                	push   $0x0
8010588f:	56                   	push   %esi
80105890:	e8 6b f1 ff ff       	call   80104a00 <memset>
80105895:	83 c4 10             	add    $0x10,%esp
80105898:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010589f:	00 
    if(i >= NELEM(argv))
      return -1;
    if(fetchint(uargv+4*i, (int*)&uarg) < 0)
801058a0:	83 ec 08             	sub    $0x8,%esp
801058a3:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
801058a9:	50                   	push   %eax
801058aa:	8d 04 9d 00 00 00 00 	lea    0x0(,%ebx,4),%eax
801058b1:	03 85 60 ff ff ff    	add    -0xa0(%ebp),%eax
801058b7:	50                   	push   %eax
801058b8:	e8 73 f3 ff ff       	call   80104c30 <fetchint>
801058bd:	83 c4 10             	add    $0x10,%esp
801058c0:	85 c0                	test   %eax,%eax
801058c2:	78 26                	js     801058ea <sys_exec+0xaa>
      return -1;
    if(uarg == 0){
801058c4:	8b 85 64 ff ff ff    	mov    -0x9c(%ebp),%eax
801058ca:	85 c0                	test   %eax,%eax
801058cc:	74 32                	je     80105900 <sys_exec+0xc0>
      argv[i] = 0;
      break;
    }
    if(fetchstr(uarg, &argv[i]) < 0)
801058ce:	83 ec 08             	sub    $0x8,%esp
801058d1:	8d 14 9e             	lea    (%esi,%ebx,4),%edx
801058d4:	52                   	push   %edx
801058d5:	50                   	push   %eax
801058d6:	e8 95 f3 ff ff       	call   80104c70 <fetchstr>
801058db:	83 c4 10             	add    $0x10,%esp
801058de:	85 c0                	test   %eax,%eax
801058e0:	78 08                	js     801058ea <sys_exec+0xaa>
  for(i=0;; i++){
801058e2:	83 c3 01             	add    $0x1,%ebx
    if(i >= NELEM(argv))
801058e5:	83 fb 20             	cmp    $0x20,%ebx
801058e8:	75 b6                	jne    801058a0 <sys_exec+0x60>
      return -1;
  }
  return exec(path, argv);
}
801058ea:	8d 65 f4             	lea    -0xc(%ebp),%esp
    return -1;
801058ed:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
801058f2:	5b                   	pop    %ebx
801058f3:	5e                   	pop    %esi
801058f4:	5f                   	pop    %edi
801058f5:	5d                   	pop    %ebp
801058f6:	c3                   	ret
801058f7:	90                   	nop
801058f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801058ff:	00 
      argv[i] = 0;
80105900:	c7 84 9d 68 ff ff ff 	movl   $0x0,-0x98(%ebp,%ebx,4)
80105907:	00 00 00 00 
  return exec(path, argv);
8010590b:	83 ec 08             	sub    $0x8,%esp
8010590e:	56                   	push   %esi
8010590f:	ff b5 5c ff ff ff    	push   -0xa4(%ebp)
80105915:	e8 f6 b1 ff ff       	call   80100b10 <exec>
8010591a:	83 c4 10             	add    $0x10,%esp
}
8010591d:	8d 65 f4             	lea    -0xc(%ebp),%esp
80105920:	5b                   	pop    %ebx
80105921:	5e                   	pop    %esi
80105922:	5f                   	pop    %edi
80105923:	5d                   	pop    %ebp
80105924:	c3                   	ret
80105925:	8d 76 00             	lea    0x0(%esi),%esi
80105928:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010592f:	00 

80105930 <sys_pipe>:

int
sys_pipe(void)
{
80105930:	55                   	push   %ebp
80105931:	89 e5                	mov    %esp,%ebp
80105933:	57                   	push   %edi
80105934:	56                   	push   %esi
  int *fd;
  struct file *rf, *wf;
  int fd0, fd1;

  if(argptr(0, (void*)&fd, 2*sizeof(fd[0])) < 0)
80105935:	8d 45 dc             	lea    -0x24(%ebp),%eax
{
80105938:	53                   	push   %ebx
80105939:	83 ec 20             	sub    $0x20,%esp
  if(argptr(0, (void*)&fd, 2*sizeof(fd[0])) < 0)
8010593c:	6a 08                	push   $0x8
8010593e:	50                   	push   %eax
8010593f:	6a 00                	push   $0x0
80105941:	e8 da f3 ff ff       	call   80104d20 <argptr>
80105946:	83 c4 10             	add    $0x10,%esp
80105949:	85 c0                	test   %eax,%eax
8010594b:	0f 88 93 00 00 00    	js     801059e4 <sys_pipe+0xb4>
    return -1;
  if(pipealloc(&rf, &wf) < 0)
80105951:	83 ec 08             	sub    $0x8,%esp
80105954:	8d 45 e4             	lea    -0x1c(%ebp),%eax
80105957:	50                   	push   %eax
80105958:	8d 45 e0             	lea    -0x20(%ebp),%eax
8010595b:	50                   	push   %eax
8010595c:	e8 1f dd ff ff       	call   80103680 <pipealloc>
80105961:	83 c4 10             	add    $0x10,%esp
80105964:	85 c0                	test   %eax,%eax
80105966:	78 7c                	js     801059e4 <sys_pipe+0xb4>
    return -1;
  fd0 = -1;
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
80105968:	8b 7d e0             	mov    -0x20(%ebp),%edi
  for(fd = 0; fd < NOFILE; fd++){
8010596b:	31 db                	xor    %ebx,%ebx
  struct proc *curproc = myproc();
8010596d:	e8 ae e2 ff ff       	call   80103c20 <myproc>
    if(curproc->ofile[fd] == 0){
80105972:	8b 74 98 28          	mov    0x28(%eax,%ebx,4),%esi
80105976:	85 f6                	test   %esi,%esi
80105978:	74 16                	je     80105990 <sys_pipe+0x60>
8010597a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  for(fd = 0; fd < NOFILE; fd++){
80105980:	83 c3 01             	add    $0x1,%ebx
80105983:	83 fb 10             	cmp    $0x10,%ebx
80105986:	74 45                	je     801059cd <sys_pipe+0x9d>
    if(curproc->ofile[fd] == 0){
80105988:	8b 74 98 28          	mov    0x28(%eax,%ebx,4),%esi
8010598c:	85 f6                	test   %esi,%esi
8010598e:	75 f0                	jne    80105980 <sys_pipe+0x50>
      curproc->ofile[fd] = f;
80105990:	8d 73 08             	lea    0x8(%ebx),%esi
80105993:	89 7c b0 08          	mov    %edi,0x8(%eax,%esi,4)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
80105997:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  struct proc *curproc = myproc();
8010599a:	e8 81 e2 ff ff       	call   80103c20 <myproc>
8010599f:	89 c2                	mov    %eax,%edx
  for(fd = 0; fd < NOFILE; fd++){
801059a1:	31 c0                	xor    %eax,%eax
801059a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
801059a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801059af:	00 
    if(curproc->ofile[fd] == 0){
801059b0:	8b 4c 82 28          	mov    0x28(%edx,%eax,4),%ecx
801059b4:	85 c9                	test   %ecx,%ecx
801059b6:	74 38                	je     801059f0 <sys_pipe+0xc0>
  for(fd = 0; fd < NOFILE; fd++){
801059b8:	83 c0 01             	add    $0x1,%eax
801059bb:	83 f8 10             	cmp    $0x10,%eax
801059be:	75 f0                	jne    801059b0 <sys_pipe+0x80>
    if(fd0 >= 0)
      myproc()->ofile[fd0] = 0;
801059c0:	e8 5b e2 ff ff       	call   80103c20 <myproc>
801059c5:	c7 44 b0 08 00 00 00 	movl   $0x0,0x8(%eax,%esi,4)
801059cc:	00 
    fileclose(rf);
801059cd:	83 ec 0c             	sub    $0xc,%esp
801059d0:	ff 75 e0             	push   -0x20(%ebp)
801059d3:	e8 a8 b5 ff ff       	call   80100f80 <fileclose>
    fileclose(wf);
801059d8:	58                   	pop    %eax
801059d9:	ff 75 e4             	push   -0x1c(%ebp)
801059dc:	e8 9f b5 ff ff       	call   80100f80 <fileclose>
    return -1;
801059e1:	83 c4 10             	add    $0x10,%esp
    return -1;
801059e4:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
801059e9:	eb 16                	jmp    80105a01 <sys_pipe+0xd1>
801059eb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      curproc->ofile[fd] = f;
801059f0:	89 7c 82 28          	mov    %edi,0x28(%edx,%eax,4)
  }
  fd[0] = fd0;
801059f4:	8b 55 dc             	mov    -0x24(%ebp),%edx
801059f7:	89 1a                	mov    %ebx,(%edx)
  fd[1] = fd1;
801059f9:	8b 55 dc             	mov    -0x24(%ebp),%edx
801059fc:	89 42 04             	mov    %eax,0x4(%edx)
  return 0;
801059ff:	31 c0                	xor    %eax,%eax
}
80105a01:	8d 65 f4             	lea    -0xc(%ebp),%esp
80105a04:	5b                   	pop    %ebx
80105a05:	5e                   	pop    %esi
80105a06:	5f                   	pop    %edi
80105a07:	5d                   	pop    %ebp
80105a08:	c3                   	ret
80105a09:	66 90                	xchg   %ax,%ax
80105a0b:	66 90                	xchg   %ax,%ax
80105a0d:	66 90                	xchg   %ax,%ax
80105a0f:	90                   	nop

80105a10 <sys_fork>:
#include "proc.h"

int
sys_fork(void)
{
  return fork();
80105a10:	e9 bb e3 ff ff       	jmp    80103dd0 <fork>
80105a15:	8d 76 00             	lea    0x0(%esi),%esi
80105a18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105a1f:	00 

80105a20 <sys_exit>:
}

int
sys_exit(void)
{
80105a20:	55                   	push   %ebp
80105a21:	89 e5                	mov    %esp,%ebp
80105a23:	83 ec 08             	sub    $0x8,%esp
  exit();
80105a26:	e8 15 e6 ff ff       	call   80104040 <exit>
  return 0;  // not reached
}
80105a2b:	31 c0                	xor    %eax,%eax
80105a2d:	c9                   	leave
80105a2e:	c3                   	ret
80105a2f:	90                   	nop

80105a30 <sys_wait>:

int
sys_wait(void)
{
  return wait();
80105a30:	e9 4b e7 ff ff       	jmp    80104180 <wait>
80105a35:	8d 76 00             	lea    0x0(%esi),%esi
80105a38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105a3f:	00 

80105a40 <sys_kill>:
}

int
sys_kill(void)
{
80105a40:	55                   	push   %ebp
80105a41:	89 e5                	mov    %esp,%ebp
80105a43:	83 ec 20             	sub    $0x20,%esp
  int pid;

  if(argint(0, &pid) < 0)
80105a46:	8d 45 f4             	lea    -0xc(%ebp),%eax
80105a49:	50                   	push   %eax
80105a4a:	6a 00                	push   $0x0
80105a4c:	e8 7f f2 ff ff       	call   80104cd0 <argint>
80105a51:	83 c4 10             	add    $0x10,%esp
80105a54:	85 c0                	test   %eax,%eax
80105a56:	78 18                	js     80105a70 <sys_kill+0x30>
    return -1;
  return kill(pid);
80105a58:	83 ec 0c             	sub    $0xc,%esp
80105a5b:	ff 75 f4             	push   -0xc(%ebp)
80105a5e:	e8 cd e9 ff ff       	call   80104430 <kill>
80105a63:	83 c4 10             	add    $0x10,%esp
}
80105a66:	c9                   	leave
80105a67:	c3                   	ret
80105a68:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105a6f:	00 
80105a70:	c9                   	leave
    return -1;
80105a71:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80105a76:	c3                   	ret
80105a77:	90                   	nop
80105a78:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105a7f:	00 

80105a80 <sys_getpid>:

int
sys_getpid(void)
{
80105a80:	55                   	push   %ebp
80105a81:	89 e5                	mov    %esp,%ebp
80105a83:	83 ec 08             	sub    $0x8,%esp
  return myproc()->pid;
80105a86:	e8 95 e1 ff ff       	call   80103c20 <myproc>
80105a8b:	8b 40 10             	mov    0x10(%eax),%eax
}
80105a8e:	c9                   	leave
80105a8f:	c3                   	ret

80105a90 <sys_sbrk>:

int
sys_sbrk(void)
{
80105a90:	55                   	push   %ebp
80105a91:	89 e5                	mov    %esp,%ebp
80105a93:	53                   	push   %ebx
  int addr;
  int n;

  if(argint(0, &n) < 0)
80105a94:	8d 45 f4             	lea    -0xc(%ebp),%eax
{
80105a97:	83 ec 1c             	sub    $0x1c,%esp
  if(argint(0, &n) < 0)
80105a9a:	50                   	push   %eax
80105a9b:	6a 00                	push   $0x0
80105a9d:	e8 2e f2 ff ff       	call   80104cd0 <argint>
80105aa2:	83 c4 10             	add    $0x10,%esp
80105aa5:	85 c0                	test   %eax,%eax
80105aa7:	78 27                	js     80105ad0 <sys_sbrk+0x40>
    return -1;
  addr = myproc()->sz;
80105aa9:	e8 72 e1 ff ff       	call   80103c20 <myproc>
  if(growproc(n) < 0)
80105aae:	83 ec 0c             	sub    $0xc,%esp
  addr = myproc()->sz;
80105ab1:	8b 18                	mov    (%eax),%ebx
  if(growproc(n) < 0)
80105ab3:	ff 75 f4             	push   -0xc(%ebp)
80105ab6:	e8 85 e2 ff ff       	call   80103d40 <growproc>
80105abb:	83 c4 10             	add    $0x10,%esp
80105abe:	85 c0                	test   %eax,%eax
80105ac0:	78 0e                	js     80105ad0 <sys_sbrk+0x40>
  addr = myproc()->sz;
80105ac2:	89 d8                	mov    %ebx,%eax
    return -1;
  return addr;
}
80105ac4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80105ac7:	c9                   	leave
80105ac8:	c3                   	ret
80105ac9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    return -1;
80105ad0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80105ad5:	eb ed                	jmp    80105ac4 <sys_sbrk+0x34>
80105ad7:	90                   	nop
80105ad8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105adf:	00 

80105ae0 <sys_sleep>:

int
sys_sleep(void)
{
80105ae0:	55                   	push   %ebp
80105ae1:	89 e5                	mov    %esp,%ebp
80105ae3:	53                   	push   %ebx
  int n;
  uint ticks0;

  if(argint(0, &n) < 0)
80105ae4:	8d 45 f4             	lea    -0xc(%ebp),%eax
{
80105ae7:	83 ec 1c             	sub    $0x1c,%esp
  if(argint(0, &n) < 0)
80105aea:	50                   	push   %eax
80105aeb:	6a 00                	push   $0x0
80105aed:	e8 de f1 ff ff       	call   80104cd0 <argint>
80105af2:	83 c4 10             	add    $0x10,%esp
80105af5:	85 c0                	test   %eax,%eax
80105af7:	78 64                	js     80105b5d <sys_sleep+0x7d>
    return -1;
  acquire(&tickslock);
80105af9:	83 ec 0c             	sub    $0xc,%esp
80105afc:	68 a0 3c 11 80       	push   $0x80113ca0
80105b01:	e8 da ed ff ff       	call   801048e0 <acquire>
  ticks0 = ticks;
  while(ticks - ticks0 < n){
80105b06:	8b 55 f4             	mov    -0xc(%ebp),%edx
80105b09:	83 c4 10             	add    $0x10,%esp
80105b0c:	85 d2                	test   %edx,%edx
80105b0e:	74 58                	je     80105b68 <sys_sleep+0x88>
  ticks0 = ticks;
80105b10:	8b 1d 80 3c 11 80    	mov    0x80113c80,%ebx
80105b16:	eb 29                	jmp    80105b41 <sys_sleep+0x61>
80105b18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105b1f:	00 
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
80105b20:	83 ec 08             	sub    $0x8,%esp
80105b23:	68 a0 3c 11 80       	push   $0x80113ca0
80105b28:	68 80 3c 11 80       	push   $0x80113c80
80105b2d:	e8 de e7 ff ff       	call   80104310 <sleep>
  while(ticks - ticks0 < n){
80105b32:	a1 80 3c 11 80       	mov    0x80113c80,%eax
80105b37:	83 c4 10             	add    $0x10,%esp
80105b3a:	29 d8                	sub    %ebx,%eax
80105b3c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
80105b3f:	73 27                	jae    80105b68 <sys_sleep+0x88>
    if(myproc()->killed){
80105b41:	e8 da e0 ff ff       	call   80103c20 <myproc>
80105b46:	8b 40 24             	mov    0x24(%eax),%eax
80105b49:	85 c0                	test   %eax,%eax
80105b4b:	74 d3                	je     80105b20 <sys_sleep+0x40>
      release(&tickslock);
80105b4d:	83 ec 0c             	sub    $0xc,%esp
80105b50:	68 a0 3c 11 80       	push   $0x80113ca0
80105b55:	e8 26 ed ff ff       	call   80104880 <release>
      return -1;
80105b5a:	83 c4 10             	add    $0x10,%esp
    return -1;
80105b5d:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80105b62:	eb 16                	jmp    80105b7a <sys_sleep+0x9a>
80105b64:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  }
  release(&tickslock);
80105b68:	83 ec 0c             	sub    $0xc,%esp
80105b6b:	68 a0 3c 11 80       	push   $0x80113ca0
80105b70:	e8 0b ed ff ff       	call   80104880 <release>
  return 0;
80105b75:	83 c4 10             	add    $0x10,%esp
80105b78:	31 c0                	xor    %eax,%eax
}
80105b7a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80105b7d:	c9                   	leave
80105b7e:	c3                   	ret
80105b7f:	90                   	nop

80105b80 <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
int
sys_uptime(void)
{
80105b80:	55                   	push   %ebp
80105b81:	89 e5                	mov    %esp,%ebp
80105b83:	53                   	push   %ebx
80105b84:	83 ec 10             	sub    $0x10,%esp
  uint xticks;

  acquire(&tickslock);
80105b87:	68 a0 3c 11 80       	push   $0x80113ca0
80105b8c:	e8 4f ed ff ff       	call   801048e0 <acquire>
  xticks = ticks;
80105b91:	8b 1d 80 3c 11 80    	mov    0x80113c80,%ebx
  release(&tickslock);
80105b97:	c7 04 24 a0 3c 11 80 	movl   $0x80113ca0,(%esp)
80105b9e:	e8 dd ec ff ff       	call   80104880 <release>
  return xticks;
}
80105ba3:	89 d8                	mov    %ebx,%eax
80105ba5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80105ba8:	c9                   	leave
80105ba9:	c3                   	ret

80105baa <alltraps>:

  # vectors.S sends all traps here.
.globl alltraps
alltraps:
  # Build trap frame.
  pushl %ds
80105baa:	1e                   	push   %ds
  pushl %es
80105bab:	06                   	push   %es
  pushl %fs
80105bac:	0f a0                	push   %fs
  pushl %gs
80105bae:	0f a8                	push   %gs
  pushal
80105bb0:	60                   	pusha
  
  # Set up data segments.
  movw $(SEG_KDATA<<3), %ax
80105bb1:	66 b8 10 00          	mov    $0x10,%ax
  movw %ax, %ds
80105bb5:	8e d8                	mov    %eax,%ds
  movw %ax, %es
80105bb7:	8e c0                	mov    %eax,%es

  # Call trap(tf), where tf=%esp
  pushl %esp
80105bb9:	54                   	push   %esp
  call trap
80105bba:	e8 21 01 00 00       	call   80105ce0 <trap>
  addl $4, %esp
80105bbf:	83 c4 04             	add    $0x4,%esp

80105bc2 <trapret>:

  # Return falls through to trapret...
.globl trapret
trapret:
  popal
80105bc2:	61                   	popa
  popl %gs
80105bc3:	0f a9                	pop    %gs
  popl %fs
80105bc5:	0f a1                	pop    %fs
  popl %es
80105bc7:	07                   	pop    %es
  popl %ds
80105bc8:	1f                   	pop    %ds
  addl $0x8, %esp  # trapno and errcode
80105bc9:	83 c4 08             	add    $0x8,%esp
  iret
80105bcc:	cf                   	iret
80105bcd:	66 90                	xchg   %ax,%ax
80105bcf:	66 90                	xchg   %ax,%ax
80105bd1:	66 90                	xchg   %ax,%ax
80105bd3:	66 90                	xchg   %ax,%ax
80105bd5:	66 90                	xchg   %ax,%ax
80105bd7:	66 90                	xchg   %ax,%ax
80105bd9:	66 90                	xchg   %ax,%ax
80105bdb:	66 90                	xchg   %ax,%ax
80105bdd:	66 90                	xchg   %ax,%ax
80105bdf:	66 90                	xchg   %ax,%ax
80105be1:	66 90                	xchg   %ax,%ax
80105be3:	66 90                	xchg   %ax,%ax
80105be5:	66 90                	xchg   %ax,%ax
80105be7:	66 90                	xchg   %ax,%ax
80105be9:	66 90                	xchg   %ax,%ax
80105beb:	66 90                	xchg   %ax,%ax
80105bed:	66 90                	xchg   %ax,%ax
80105bef:	66 90                	xchg   %ax,%ax
80105bf1:	66 90                	xchg   %ax,%ax
80105bf3:	66 90                	xchg   %ax,%ax
80105bf5:	66 90                	xchg   %ax,%ax
80105bf7:	66 90                	xchg   %ax,%ax
80105bf9:	66 90                	xchg   %ax,%ax
80105bfb:	66 90                	xchg   %ax,%ax
80105bfd:	66 90                	xchg   %ax,%ax
80105bff:	90                   	nop

80105c00 <tvinit>:
struct spinlock tickslock;
uint ticks;

void
tvinit(void)
{
80105c00:	55                   	push   %ebp
  int i;

  for(i = 0; i < 256; i++)
80105c01:	31 c0                	xor    %eax,%eax
{
80105c03:	89 e5                	mov    %esp,%ebp
80105c05:	83 ec 08             	sub    $0x8,%esp
80105c08:	eb 36                	jmp    80105c40 <tvinit+0x40>
80105c0a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80105c10:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105c17:	00 
80105c18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105c1f:	00 
80105c20:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105c27:	00 
80105c28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105c2f:	00 
80105c30:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105c37:	00 
80105c38:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105c3f:	00 
    SETGATE(idt[i], 0, SEG_KCODE<<3, vectors[i], 0);
80105c40:	8b 14 85 08 a0 10 80 	mov    -0x7fef5ff8(,%eax,4),%edx
80105c47:	c7 04 c5 e2 3c 11 80 	movl   $0x8e000008,-0x7feec31e(,%eax,8)
80105c4e:	08 00 00 8e 
80105c52:	66 89 14 c5 e0 3c 11 	mov    %dx,-0x7feec320(,%eax,8)
80105c59:	80 
80105c5a:	c1 ea 10             	shr    $0x10,%edx
80105c5d:	66 89 14 c5 e6 3c 11 	mov    %dx,-0x7feec31a(,%eax,8)
80105c64:	80 
  for(i = 0; i < 256; i++)
80105c65:	83 c0 01             	add    $0x1,%eax
80105c68:	3d 00 01 00 00       	cmp    $0x100,%eax
80105c6d:	75 d1                	jne    80105c40 <tvinit+0x40>
  SETGATE(idt[T_SYSCALL], 1, SEG_KCODE<<3, vectors[T_SYSCALL], DPL_USER);

  initlock(&tickslock, "time");
80105c6f:	83 ec 08             	sub    $0x8,%esp
  SETGATE(idt[T_SYSCALL], 1, SEG_KCODE<<3, vectors[T_SYSCALL], DPL_USER);
80105c72:	a1 08 a1 10 80       	mov    0x8010a108,%eax
80105c77:	c7 05 e2 3e 11 80 08 	movl   $0xef000008,0x80113ee2
80105c7e:	00 00 ef 
  initlock(&tickslock, "time");
80105c81:	68 32 79 10 80       	push   $0x80107932
80105c86:	68 a0 3c 11 80       	push   $0x80113ca0
  SETGATE(idt[T_SYSCALL], 1, SEG_KCODE<<3, vectors[T_SYSCALL], DPL_USER);
80105c8b:	66 a3 e0 3e 11 80    	mov    %ax,0x80113ee0
80105c91:	c1 e8 10             	shr    $0x10,%eax
80105c94:	66 a3 e6 3e 11 80    	mov    %ax,0x80113ee6
  initlock(&tickslock, "time");
80105c9a:	e8 21 ea ff ff       	call   801046c0 <initlock>
}
80105c9f:	83 c4 10             	add    $0x10,%esp
80105ca2:	c9                   	leave
80105ca3:	c3                   	ret
80105ca4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80105ca8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105caf:	00 

80105cb0 <idtinit>:

void
idtinit(void)
{
80105cb0:	55                   	push   %ebp
  pd[0] = size-1;
80105cb1:	b8 ff 07 00 00       	mov    $0x7ff,%eax
80105cb6:	89 e5                	mov    %esp,%ebp
80105cb8:	83 ec 10             	sub    $0x10,%esp
80105cbb:	66 89 45 fa          	mov    %ax,-0x6(%ebp)
  pd[1] = (uint)p;
80105cbf:	b8 e0 3c 11 80       	mov    $0x80113ce0,%eax
80105cc4:	66 89 45 fc          	mov    %ax,-0x4(%ebp)
  pd[2] = (uint)p >> 16;
80105cc8:	c1 e8 10             	shr    $0x10,%eax
80105ccb:	66 89 45 fe          	mov    %ax,-0x2(%ebp)
  asm volatile("lidt (%0)" : : "r" (pd));
80105ccf:	8d 45 fa             	lea    -0x6(%ebp),%eax
80105cd2:	0f 01 18             	lidtl  (%eax)
  lidt(idt, sizeof(idt));
}
80105cd5:	c9                   	leave
80105cd6:	c3                   	ret
80105cd7:	90                   	nop
80105cd8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105cdf:	00 

80105ce0 <trap>:

//PAGEBREAK: 41
void
trap(struct trapframe *tf)
{
80105ce0:	55                   	push   %ebp
80105ce1:	89 e5                	mov    %esp,%ebp
80105ce3:	57                   	push   %edi
80105ce4:	56                   	push   %esi
80105ce5:	53                   	push   %ebx
80105ce6:	83 ec 1c             	sub    $0x1c,%esp
80105ce9:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(tf->trapno == T_SYSCALL){
80105cec:	8b 43 30             	mov    0x30(%ebx),%eax
80105cef:	83 f8 40             	cmp    $0x40,%eax
80105cf2:	0f 84 68 01 00 00    	je     80105e60 <trap+0x180>
    if(myproc()->killed)
      exit();
    return;
  }

  switch(tf->trapno){
80105cf8:	83 e8 20             	sub    $0x20,%eax
80105cfb:	83 f8 1f             	cmp    $0x1f,%eax
80105cfe:	0f 87 7c 00 00 00    	ja     80105d80 <trap+0xa0>
80105d04:	ff 24 85 78 7e 10 80 	jmp    *-0x7fef8188(,%eax,4)
80105d0b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      release(&tickslock);
    }
    lapiceoi();
    break;
  case T_IRQ0 + IRQ_IDE:
    ideintr();
80105d10:	e8 fb c6 ff ff       	call   80102410 <ideintr>
    lapiceoi();
80105d15:	e8 06 ce ff ff       	call   80102b20 <lapiceoi>
  }

  // Force process exit if it has been killed and is in user space.
  // (If it is still executing in the kernel, let it keep running
  // until it gets to the regular system call return.)
  if(myproc() && myproc()->killed && (tf->cs&3) == DPL_USER)
80105d1a:	e8 01 df ff ff       	call   80103c20 <myproc>
80105d1f:	85 c0                	test   %eax,%eax
80105d21:	74 1a                	je     80105d3d <trap+0x5d>
80105d23:	e8 f8 de ff ff       	call   80103c20 <myproc>
80105d28:	8b 50 24             	mov    0x24(%eax),%edx
80105d2b:	85 d2                	test   %edx,%edx
80105d2d:	74 0e                	je     80105d3d <trap+0x5d>
80105d2f:	0f b7 43 3c          	movzwl 0x3c(%ebx),%eax
80105d33:	f7 d0                	not    %eax
80105d35:	a8 03                	test   $0x3,%al
80105d37:	0f 84 eb 01 00 00    	je     80105f28 <trap+0x248>
    exit();

  // Force process to give up CPU on clock tick.
  // If interrupts were on while locks held, would need to check nlock.
  if(myproc() && myproc()->state == RUNNING &&
80105d3d:	e8 de de ff ff       	call   80103c20 <myproc>
80105d42:	85 c0                	test   %eax,%eax
80105d44:	74 0f                	je     80105d55 <trap+0x75>
80105d46:	e8 d5 de ff ff       	call   80103c20 <myproc>
80105d4b:	83 78 0c 04          	cmpl   $0x4,0xc(%eax)
80105d4f:	0f 84 ab 00 00 00    	je     80105e00 <trap+0x120>
     tf->trapno == T_IRQ0+IRQ_TIMER)
    yield();

  // Check if the process has been killed since we yielded
  if(myproc() && myproc()->killed && (tf->cs&3) == DPL_USER)
80105d55:	e8 c6 de ff ff       	call   80103c20 <myproc>
80105d5a:	85 c0                	test   %eax,%eax
80105d5c:	74 1a                	je     80105d78 <trap+0x98>
80105d5e:	e8 bd de ff ff       	call   80103c20 <myproc>
80105d63:	8b 40 24             	mov    0x24(%eax),%eax
80105d66:	85 c0                	test   %eax,%eax
80105d68:	74 0e                	je     80105d78 <trap+0x98>
80105d6a:	0f b7 43 3c          	movzwl 0x3c(%ebx),%eax
80105d6e:	f7 d0                	not    %eax
80105d70:	a8 03                	test   $0x3,%al
80105d72:	0f 84 15 01 00 00    	je     80105e8d <trap+0x1ad>
    exit();
}
80105d78:	8d 65 f4             	lea    -0xc(%ebp),%esp
80105d7b:	5b                   	pop    %ebx
80105d7c:	5e                   	pop    %esi
80105d7d:	5f                   	pop    %edi
80105d7e:	5d                   	pop    %ebp
80105d7f:	c3                   	ret
    if(myproc() == 0 || (tf->cs&3) == 0){
80105d80:	e8 9b de ff ff       	call   80103c20 <myproc>
    cprintf("pid %d %s: trap %d err %d on cpu %d "
80105d85:	8b 73 38             	mov    0x38(%ebx),%esi
80105d88:	89 75 e4             	mov    %esi,-0x1c(%ebp)
    if(myproc() == 0 || (tf->cs&3) == 0){
80105d8b:	85 c0                	test   %eax,%eax
80105d8d:	0f 84 af 01 00 00    	je     80105f42 <trap+0x262>
80105d93:	f6 43 3c 03          	testb  $0x3,0x3c(%ebx)
80105d97:	0f 84 a5 01 00 00    	je     80105f42 <trap+0x262>

static inline uint
rcr2(void)
{
  uint val;
  asm volatile("movl %%cr2,%0" : "=r" (val));
80105d9d:	0f 20 d7             	mov    %cr2,%edi
    cprintf("pid %d %s: trap %d err %d on cpu %d "
80105da0:	e8 5b de ff ff       	call   80103c00 <cpuid>
80105da5:	8b 4b 30             	mov    0x30(%ebx),%ecx
80105da8:	89 45 d8             	mov    %eax,-0x28(%ebp)
80105dab:	8b 43 34             	mov    0x34(%ebx),%eax
80105dae:	89 4d dc             	mov    %ecx,-0x24(%ebp)
80105db1:	89 45 e0             	mov    %eax,-0x20(%ebp)
            myproc()->pid, myproc()->name, tf->trapno,
80105db4:	e8 67 de ff ff       	call   80103c20 <myproc>
80105db9:	8d 70 6c             	lea    0x6c(%eax),%esi
80105dbc:	e8 5f de ff ff       	call   80103c20 <myproc>
    cprintf("pid %d %s: trap %d err %d on cpu %d "
80105dc1:	57                   	push   %edi
80105dc2:	ff 75 e4             	push   -0x1c(%ebp)
80105dc5:	8b 55 d8             	mov    -0x28(%ebp),%edx
80105dc8:	52                   	push   %edx
80105dc9:	ff 75 e0             	push   -0x20(%ebp)
80105dcc:	8b 4d dc             	mov    -0x24(%ebp),%ecx
80105dcf:	51                   	push   %ecx
80105dd0:	56                   	push   %esi
80105dd1:	ff 70 10             	push   0x10(%eax)
80105dd4:	68 60 7b 10 80       	push   $0x80107b60
80105dd9:	e8 f2 a8 ff ff       	call   801006d0 <cprintf>
    myproc()->killed = 1;
80105dde:	83 c4 20             	add    $0x20,%esp
80105de1:	e8 3a de ff ff       	call   80103c20 <myproc>
80105de6:	c7 40 24 01 00 00 00 	movl   $0x1,0x24(%eax)
  if(myproc() && myproc()->killed && (tf->cs&3) == DPL_USER)
80105ded:	e8 2e de ff ff       	call   80103c20 <myproc>
80105df2:	85 c0                	test   %eax,%eax
80105df4:	0f 85 29 ff ff ff    	jne    80105d23 <trap+0x43>
80105dfa:	e9 3e ff ff ff       	jmp    80105d3d <trap+0x5d>
80105dff:	90                   	nop
  if(myproc() && myproc()->state == RUNNING &&
80105e00:	83 7b 30 20          	cmpl   $0x20,0x30(%ebx)
80105e04:	0f 85 4b ff ff ff    	jne    80105d55 <trap+0x75>
    yield();
80105e0a:	e8 b1 e4 ff ff       	call   801042c0 <yield>
80105e0f:	e9 41 ff ff ff       	jmp    80105d55 <trap+0x75>
80105e14:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    cprintf("cpu%d: spurious interrupt at %x:%x\n",
80105e18:	8b 4b 38             	mov    0x38(%ebx),%ecx
80105e1b:	0f b7 53 3c          	movzwl 0x3c(%ebx),%edx
80105e1f:	89 4d e0             	mov    %ecx,-0x20(%ebp)
80105e22:	89 55 e4             	mov    %edx,-0x1c(%ebp)
80105e25:	e8 d6 dd ff ff       	call   80103c00 <cpuid>
80105e2a:	8b 4d e0             	mov    -0x20(%ebp),%ecx
80105e2d:	51                   	push   %ecx
80105e2e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
80105e31:	52                   	push   %edx
80105e32:	50                   	push   %eax
80105e33:	68 08 7b 10 80       	push   $0x80107b08
80105e38:	e8 93 a8 ff ff       	call   801006d0 <cprintf>
    lapiceoi();
80105e3d:	e8 de cc ff ff       	call   80102b20 <lapiceoi>
    break;
80105e42:	83 c4 10             	add    $0x10,%esp
  if(myproc() && myproc()->killed && (tf->cs&3) == DPL_USER)
80105e45:	e8 d6 dd ff ff       	call   80103c20 <myproc>
80105e4a:	85 c0                	test   %eax,%eax
80105e4c:	0f 85 d1 fe ff ff    	jne    80105d23 <trap+0x43>
80105e52:	e9 e6 fe ff ff       	jmp    80105d3d <trap+0x5d>
80105e57:	90                   	nop
80105e58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105e5f:	00 
    if(myproc()->killed)
80105e60:	e8 bb dd ff ff       	call   80103c20 <myproc>
80105e65:	8b 70 24             	mov    0x24(%eax),%esi
80105e68:	85 f6                	test   %esi,%esi
80105e6a:	0f 85 c8 00 00 00    	jne    80105f38 <trap+0x258>
    myproc()->tf = tf;
80105e70:	e8 ab dd ff ff       	call   80103c20 <myproc>
80105e75:	89 58 18             	mov    %ebx,0x18(%eax)
    syscall();
80105e78:	e8 93 ef ff ff       	call   80104e10 <syscall>
    if(myproc()->killed)
80105e7d:	e8 9e dd ff ff       	call   80103c20 <myproc>
80105e82:	8b 48 24             	mov    0x24(%eax),%ecx
80105e85:	85 c9                	test   %ecx,%ecx
80105e87:	0f 84 eb fe ff ff    	je     80105d78 <trap+0x98>
}
80105e8d:	8d 65 f4             	lea    -0xc(%ebp),%esp
80105e90:	5b                   	pop    %ebx
80105e91:	5e                   	pop    %esi
80105e92:	5f                   	pop    %edi
80105e93:	5d                   	pop    %ebp
      exit();
80105e94:	e9 a7 e1 ff ff       	jmp    80104040 <exit>
80105e99:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    uartintr();
80105ea0:	e8 4b 02 00 00       	call   801060f0 <uartintr>
    lapiceoi();
80105ea5:	e8 76 cc ff ff       	call   80102b20 <lapiceoi>
  if(myproc() && myproc()->killed && (tf->cs&3) == DPL_USER)
80105eaa:	e8 71 dd ff ff       	call   80103c20 <myproc>
80105eaf:	85 c0                	test   %eax,%eax
80105eb1:	0f 85 6c fe ff ff    	jne    80105d23 <trap+0x43>
80105eb7:	e9 81 fe ff ff       	jmp    80105d3d <trap+0x5d>
80105ebc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    kbdintr();
80105ec0:	e8 1b cb ff ff       	call   801029e0 <kbdintr>
    lapiceoi();
80105ec5:	e8 56 cc ff ff       	call   80102b20 <lapiceoi>
  if(myproc() && myproc()->killed && (tf->cs&3) == DPL_USER)
80105eca:	e8 51 dd ff ff       	call   80103c20 <myproc>
80105ecf:	85 c0                	test   %eax,%eax
80105ed1:	0f 85 4c fe ff ff    	jne    80105d23 <trap+0x43>
80105ed7:	e9 61 fe ff ff       	jmp    80105d3d <trap+0x5d>
80105edc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if(cpuid() == 0){
80105ee0:	e8 1b dd ff ff       	call   80103c00 <cpuid>
80105ee5:	85 c0                	test   %eax,%eax
80105ee7:	0f 85 28 fe ff ff    	jne    80105d15 <trap+0x35>
      acquire(&tickslock);
80105eed:	83 ec 0c             	sub    $0xc,%esp
80105ef0:	68 a0 3c 11 80       	push   $0x80113ca0
80105ef5:	e8 e6 e9 ff ff       	call   801048e0 <acquire>
      ticks++;
80105efa:	83 05 80 3c 11 80 01 	addl   $0x1,0x80113c80
      wakeup(&ticks);
80105f01:	c7 04 24 80 3c 11 80 	movl   $0x80113c80,(%esp)
80105f08:	e8 c3 e4 ff ff       	call   801043d0 <wakeup>
      release(&tickslock);
80105f0d:	c7 04 24 a0 3c 11 80 	movl   $0x80113ca0,(%esp)
80105f14:	e8 67 e9 ff ff       	call   80104880 <release>
80105f19:	83 c4 10             	add    $0x10,%esp
    lapiceoi();
80105f1c:	e9 f4 fd ff ff       	jmp    80105d15 <trap+0x35>
80105f21:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    exit();
80105f28:	e8 13 e1 ff ff       	call   80104040 <exit>
80105f2d:	e9 0b fe ff ff       	jmp    80105d3d <trap+0x5d>
80105f32:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      exit();
80105f38:	e8 03 e1 ff ff       	call   80104040 <exit>
80105f3d:	e9 2e ff ff ff       	jmp    80105e70 <trap+0x190>
80105f42:	0f 20 d2             	mov    %cr2,%edx
80105f45:	89 55 e0             	mov    %edx,-0x20(%ebp)
      cprintf("unexpected trap %d from cpu %d eip %x (cr2=0x%x)\n",
80105f48:	e8 b3 dc ff ff       	call   80103c00 <cpuid>
80105f4d:	8b 55 e0             	mov    -0x20(%ebp),%edx
80105f50:	83 ec 0c             	sub    $0xc,%esp
80105f53:	52                   	push   %edx
80105f54:	ff 75 e4             	push   -0x1c(%ebp)
80105f57:	50                   	push   %eax
80105f58:	ff 73 30             	push   0x30(%ebx)
80105f5b:	68 2c 7b 10 80       	push   $0x80107b2c
80105f60:	e8 6b a7 ff ff       	call   801006d0 <cprintf>
      panic("trap");
80105f65:	83 c4 14             	add    $0x14,%esp
80105f68:	68 37 79 10 80       	push   $0x80107937
80105f6d:	e8 2e a4 ff ff       	call   801003a0 <panic>
80105f72:	66 90                	xchg   %ax,%ax
80105f74:	66 90                	xchg   %ax,%ax
80105f76:	66 90                	xchg   %ax,%ax
80105f78:	66 90                	xchg   %ax,%ax
80105f7a:	66 90                	xchg   %ax,%ax
80105f7c:	66 90                	xchg   %ax,%ax
80105f7e:	66 90                	xchg   %ax,%ax

80105f80 <uartgetc>:
}

static int
uartgetc(void)
{
  if(!uart)
80105f80:	a1 e0 44 11 80       	mov    0x801144e0,%eax
80105f85:	85 c0                	test   %eax,%eax
80105f87:	74 17                	je     80105fa0 <uartgetc+0x20>
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80105f89:	ba fd 03 00 00       	mov    $0x3fd,%edx
80105f8e:	ec                   	in     (%dx),%al
    return -1;
  if(!(inb(COM1+5) & 0x01))
80105f8f:	a8 01                	test   $0x1,%al
80105f91:	74 0d                	je     80105fa0 <uartgetc+0x20>
80105f93:	ba f8 03 00 00       	mov    $0x3f8,%edx
80105f98:	ec                   	in     (%dx),%al
    return -1;
  return inb(COM1+0);
80105f99:	0f b6 c0             	movzbl %al,%eax
80105f9c:	c3                   	ret
80105f9d:	8d 76 00             	lea    0x0(%esi),%esi
    return -1;
80105fa0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80105fa5:	c3                   	ret
80105fa6:	66 90                	xchg   %ax,%ax
80105fa8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105faf:	00 

80105fb0 <uartinit>:
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80105fb0:	31 c0                	xor    %eax,%eax
80105fb2:	ba fa 03 00 00       	mov    $0x3fa,%edx
80105fb7:	ee                   	out    %al,(%dx)
80105fb8:	b8 80 ff ff ff       	mov    $0xffffff80,%eax
80105fbd:	ba fb 03 00 00       	mov    $0x3fb,%edx
80105fc2:	ee                   	out    %al,(%dx)
80105fc3:	b8 0c 00 00 00       	mov    $0xc,%eax
80105fc8:	ba f8 03 00 00       	mov    $0x3f8,%edx
80105fcd:	ee                   	out    %al,(%dx)
80105fce:	31 c0                	xor    %eax,%eax
80105fd0:	ba f9 03 00 00       	mov    $0x3f9,%edx
80105fd5:	ee                   	out    %al,(%dx)
80105fd6:	b8 03 00 00 00       	mov    $0x3,%eax
80105fdb:	ba fb 03 00 00       	mov    $0x3fb,%edx
80105fe0:	ee                   	out    %al,(%dx)
80105fe1:	ba fc 03 00 00       	mov    $0x3fc,%edx
80105fe6:	31 c0                	xor    %eax,%eax
80105fe8:	ee                   	out    %al,(%dx)
80105fe9:	b8 01 00 00 00       	mov    $0x1,%eax
80105fee:	ba f9 03 00 00       	mov    $0x3f9,%edx
80105ff3:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80105ff4:	ba fd 03 00 00       	mov    $0x3fd,%edx
80105ff9:	ec                   	in     (%dx),%al
  if(inb(COM1+5) == 0xFF)
80105ffa:	3c ff                	cmp    $0xff,%al
80105ffc:	0f 84 8e 00 00 00    	je     80106090 <uartinit+0xe0>
{
80106002:	55                   	push   %ebp
80106003:	ba fa 03 00 00       	mov    $0x3fa,%edx
80106008:	89 e5                	mov    %esp,%ebp
8010600a:	57                   	push   %edi
8010600b:	56                   	push   %esi
8010600c:	53                   	push   %ebx
8010600d:	83 ec 24             	sub    $0x24,%esp
  uart = 1;
80106010:	c7 05 e0 44 11 80 01 	movl   $0x1,0x801144e0
80106017:	00 00 00 
8010601a:	ec                   	in     (%dx),%al
8010601b:	ba f8 03 00 00       	mov    $0x3f8,%edx
80106020:	ec                   	in     (%dx),%al
  ioapicenable(IRQ_COM1, 0);
80106021:	6a 00                	push   $0x0
  for(p="xv6...\n"; *p; p++)
80106023:	bf 3c 79 10 80       	mov    $0x8010793c,%edi
  ioapicenable(IRQ_COM1, 0);
80106028:	6a 04                	push   $0x4
8010602a:	e8 51 c6 ff ff       	call   80102680 <ioapicenable>
8010602f:	83 c4 10             	add    $0x10,%esp
  for(p="xv6...\n"; *p; p++)
80106032:	c6 45 e7 78          	movb   $0x78,-0x19(%ebp)
80106036:	66 90                	xchg   %ax,%ax
80106038:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010603f:	00 
  if(!uart)
80106040:	a1 e0 44 11 80       	mov    0x801144e0,%eax
80106045:	bb 80 00 00 00       	mov    $0x80,%ebx
8010604a:	85 c0                	test   %eax,%eax
8010604c:	75 14                	jne    80106062 <uartinit+0xb2>
8010604e:	eb 26                	jmp    80106076 <uartinit+0xc6>
    microdelay(10);
80106050:	83 ec 0c             	sub    $0xc,%esp
80106053:	6a 0a                	push   $0xa
80106055:	e8 e6 ca ff ff       	call   80102b40 <microdelay>
  for(i = 0; i < 128 && !(inb(COM1+5) & 0x20); i++)
8010605a:	83 c4 10             	add    $0x10,%esp
8010605d:	83 eb 01             	sub    $0x1,%ebx
80106060:	74 0a                	je     8010606c <uartinit+0xbc>
80106062:	ba fd 03 00 00       	mov    $0x3fd,%edx
80106067:	ec                   	in     (%dx),%al
80106068:	a8 20                	test   $0x20,%al
8010606a:	74 e4                	je     80106050 <uartinit+0xa0>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
8010606c:	0f b6 45 e7          	movzbl -0x19(%ebp),%eax
80106070:	ba f8 03 00 00       	mov    $0x3f8,%edx
80106075:	ee                   	out    %al,(%dx)
  for(p="xv6...\n"; *p; p++)
80106076:	0f b6 47 01          	movzbl 0x1(%edi),%eax
8010607a:	83 c7 01             	add    $0x1,%edi
8010607d:	88 45 e7             	mov    %al,-0x19(%ebp)
80106080:	81 ff 43 79 10 80    	cmp    $0x80107943,%edi
80106086:	75 b8                	jne    80106040 <uartinit+0x90>
}
80106088:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010608b:	5b                   	pop    %ebx
8010608c:	5e                   	pop    %esi
8010608d:	5f                   	pop    %edi
8010608e:	5d                   	pop    %ebp
8010608f:	c3                   	ret
80106090:	c3                   	ret
80106091:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80106098:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010609f:	00 

801060a0 <uartputc>:
  if(!uart)
801060a0:	a1 e0 44 11 80       	mov    0x801144e0,%eax
801060a5:	85 c0                	test   %eax,%eax
801060a7:	74 3f                	je     801060e8 <uartputc+0x48>
{
801060a9:	55                   	push   %ebp
801060aa:	89 e5                	mov    %esp,%ebp
801060ac:	56                   	push   %esi
801060ad:	53                   	push   %ebx
801060ae:	bb 80 00 00 00       	mov    $0x80,%ebx
801060b3:	eb 15                	jmp    801060ca <uartputc+0x2a>
801060b5:	8d 76 00             	lea    0x0(%esi),%esi
    microdelay(10);
801060b8:	83 ec 0c             	sub    $0xc,%esp
801060bb:	6a 0a                	push   $0xa
801060bd:	e8 7e ca ff ff       	call   80102b40 <microdelay>
  for(i = 0; i < 128 && !(inb(COM1+5) & 0x20); i++)
801060c2:	83 c4 10             	add    $0x10,%esp
801060c5:	83 eb 01             	sub    $0x1,%ebx
801060c8:	74 0a                	je     801060d4 <uartputc+0x34>
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801060ca:	ba fd 03 00 00       	mov    $0x3fd,%edx
801060cf:	ec                   	in     (%dx),%al
801060d0:	a8 20                	test   $0x20,%al
801060d2:	74 e4                	je     801060b8 <uartputc+0x18>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801060d4:	8b 45 08             	mov    0x8(%ebp),%eax
801060d7:	ba f8 03 00 00       	mov    $0x3f8,%edx
801060dc:	ee                   	out    %al,(%dx)
}
801060dd:	8d 65 f8             	lea    -0x8(%ebp),%esp
801060e0:	5b                   	pop    %ebx
801060e1:	5e                   	pop    %esi
801060e2:	5d                   	pop    %ebp
801060e3:	c3                   	ret
801060e4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
801060e8:	c3                   	ret
801060e9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

801060f0 <uartintr>:

void
uartintr(void)
{
801060f0:	55                   	push   %ebp
801060f1:	89 e5                	mov    %esp,%ebp
801060f3:	83 ec 14             	sub    $0x14,%esp
  consoleintr(uartgetc);
801060f6:	68 80 5f 10 80       	push   $0x80105f80
801060fb:	e8 d0 a7 ff ff       	call   801008d0 <consoleintr>
}
80106100:	83 c4 10             	add    $0x10,%esp
80106103:	c9                   	leave
80106104:	c3                   	ret

80106105 <vector0>:
# generated by vectors.pl - do not edit
# handlers
.globl alltraps
.globl vector0
vector0:
  pushl $0
80106105:	6a 00                	push   $0x0
  pushl $0
80106107:	6a 00                	push   $0x0
  jmp alltraps
80106109:	e9 9c fa ff ff       	jmp    80105baa <alltraps>

8010610e <vector1>:
.globl vector1
vector1:
  pushl $0
8010610e:	6a 00                	push   $0x0
  pushl $1
80106110:	6a 01                	push   $0x1
  jmp alltraps
80106112:	e9 93 fa ff ff       	jmp    80105baa <alltraps>

80106117 <vector2>:
.globl vector2
vector2:
  pushl $0
80106117:	6a 00                	push   $0x0
  pushl $2
80106119:	6a 02                	push   $0x2
  jmp alltraps
8010611b:	e9 8a fa ff ff       	jmp    80105baa <alltraps>

80106120 <vector3>:
.globl vector3
vector3:
  pushl $0
80106120:	6a 00                	push   $0x0
  pushl $3
80106122:	6a 03                	push   $0x3
  jmp alltraps
80106124:	e9 81 fa ff ff       	jmp    80105baa <alltraps>

80106129 <vector4>:
.globl vector4
vector4:
  pushl $0
80106129:	6a 00                	push   $0x0
  pushl $4
8010612b:	6a 04                	push   $0x4
  jmp alltraps
8010612d:	e9 78 fa ff ff       	jmp    80105baa <alltraps>

80106132 <vector5>:
.globl vector5
vector5:
  pushl $0
80106132:	6a 00                	push   $0x0
  pushl $5
80106134:	6a 05                	push   $0x5
  jmp alltraps
80106136:	e9 6f fa ff ff       	jmp    80105baa <alltraps>

8010613b <vector6>:
.globl vector6
vector6:
  pushl $0
8010613b:	6a 00                	push   $0x0
  pushl $6
8010613d:	6a 06                	push   $0x6
  jmp alltraps
8010613f:	e9 66 fa ff ff       	jmp    80105baa <alltraps>

80106144 <vector7>:
.globl vector7
vector7:
  pushl $0
80106144:	6a 00                	push   $0x0
  pushl $7
80106146:	6a 07                	push   $0x7
  jmp alltraps
80106148:	e9 5d fa ff ff       	jmp    80105baa <alltraps>

8010614d <vector8>:
.globl vector8
vector8:
  pushl $8
8010614d:	6a 08                	push   $0x8
  jmp alltraps
8010614f:	e9 56 fa ff ff       	jmp    80105baa <alltraps>

80106154 <vector9>:
.globl vector9
vector9:
  pushl $0
80106154:	6a 00                	push   $0x0
  pushl $9
80106156:	6a 09                	push   $0x9
  jmp alltraps
80106158:	e9 4d fa ff ff       	jmp    80105baa <alltraps>

8010615d <vector10>:
.globl vector10
vector10:
  pushl $10
8010615d:	6a 0a                	push   $0xa
  jmp alltraps
8010615f:	e9 46 fa ff ff       	jmp    80105baa <alltraps>

80106164 <vector11>:
.globl vector11
vector11:
  pushl $11
80106164:	6a 0b                	push   $0xb
  jmp alltraps
80106166:	e9 3f fa ff ff       	jmp    80105baa <alltraps>

8010616b <vector12>:
.globl vector12
vector12:
  pushl $12
8010616b:	6a 0c                	push   $0xc
  jmp alltraps
8010616d:	e9 38 fa ff ff       	jmp    80105baa <alltraps>

80106172 <vector13>:
.globl vector13
vector13:
  pushl $13
80106172:	6a 0d                	push   $0xd
  jmp alltraps
80106174:	e9 31 fa ff ff       	jmp    80105baa <alltraps>

80106179 <vector14>:
.globl vector14
vector14:
  pushl $14
80106179:	6a 0e                	push   $0xe
  jmp alltraps
8010617b:	e9 2a fa ff ff       	jmp    80105baa <alltraps>

80106180 <vector15>:
.globl vector15
vector15:
  pushl $0
80106180:	6a 00                	push   $0x0
  pushl $15
80106182:	6a 0f                	push   $0xf
  jmp alltraps
80106184:	e9 21 fa ff ff       	jmp    80105baa <alltraps>

80106189 <vector16>:
.globl vector16
vector16:
  pushl $0
80106189:	6a 00                	push   $0x0
  pushl $16
8010618b:	6a 10                	push   $0x10
  jmp alltraps
8010618d:	e9 18 fa ff ff       	jmp    80105baa <alltraps>

80106192 <vector17>:
.globl vector17
vector17:
  pushl $17
80106192:	6a 11                	push   $0x11
  jmp alltraps
80106194:	e9 11 fa ff ff       	jmp    80105baa <alltraps>

80106199 <vector18>:
.globl vector18
vector18:
  pushl $0
80106199:	6a 00                	push   $0x0
  pushl $18
8010619b:	6a 12                	push   $0x12
  jmp alltraps
8010619d:	e9 08 fa ff ff       	jmp    80105baa <alltraps>

801061a2 <vector19>:
.globl vector19
vector19:
  pushl $0
801061a2:	6a 00                	push   $0x0
  pushl $19
801061a4:	6a 13                	push   $0x13
  jmp alltraps
801061a6:	e9 ff f9 ff ff       	jmp    80105baa <alltraps>

801061ab <vector20>:
.globl vector20
vector20:
  pushl $0
801061ab:	6a 00                	push   $0x0
  pushl $20
801061ad:	6a 14                	push   $0x14
  jmp alltraps
801061af:	e9 f6 f9 ff ff       	jmp    80105baa <alltraps>

801061b4 <vector21>:
.globl vector21
vector21:
  pushl $0
801061b4:	6a 00                	push   $0x0
  pushl $21
801061b6:	6a 15                	push   $0x15
  jmp alltraps
801061b8:	e9 ed f9 ff ff       	jmp    80105baa <alltraps>

801061bd <vector22>:
.globl vector22
vector22:
  pushl $0
801061bd:	6a 00                	push   $0x0
  pushl $22
801061bf:	6a 16                	push   $0x16
  jmp alltraps
801061c1:	e9 e4 f9 ff ff       	jmp    80105baa <alltraps>

801061c6 <vector23>:
.globl vector23
vector23:
  pushl $0
801061c6:	6a 00                	push   $0x0
  pushl $23
801061c8:	6a 17                	push   $0x17
  jmp alltraps
801061ca:	e9 db f9 ff ff       	jmp    80105baa <alltraps>

801061cf <vector24>:
.globl vector24
vector24:
  pushl $0
801061cf:	6a 00                	push   $0x0
  pushl $24
801061d1:	6a 18                	push   $0x18
  jmp alltraps
801061d3:	e9 d2 f9 ff ff       	jmp    80105baa <alltraps>

801061d8 <vector25>:
.globl vector25
vector25:
  pushl $0
801061d8:	6a 00                	push   $0x0
  pushl $25
801061da:	6a 19                	push   $0x19
  jmp alltraps
801061dc:	e9 c9 f9 ff ff       	jmp    80105baa <alltraps>

801061e1 <vector26>:
.globl vector26
vector26:
  pushl $0
801061e1:	6a 00                	push   $0x0
  pushl $26
801061e3:	6a 1a                	push   $0x1a
  jmp alltraps
801061e5:	e9 c0 f9 ff ff       	jmp    80105baa <alltraps>

801061ea <vector27>:
.globl vector27
vector27:
  pushl $0
801061ea:	6a 00                	push   $0x0
  pushl $27
801061ec:	6a 1b                	push   $0x1b
  jmp alltraps
801061ee:	e9 b7 f9 ff ff       	jmp    80105baa <alltraps>

801061f3 <vector28>:
.globl vector28
vector28:
  pushl $0
801061f3:	6a 00                	push   $0x0
  pushl $28
801061f5:	6a 1c                	push   $0x1c
  jmp alltraps
801061f7:	e9 ae f9 ff ff       	jmp    80105baa <alltraps>

801061fc <vector29>:
.globl vector29
vector29:
  pushl $0
801061fc:	6a 00                	push   $0x0
  pushl $29
801061fe:	6a 1d                	push   $0x1d
  jmp alltraps
80106200:	e9 a5 f9 ff ff       	jmp    80105baa <alltraps>

80106205 <vector30>:
.globl vector30
vector30:
  pushl $0
80106205:	6a 00                	push   $0x0
  pushl $30
80106207:	6a 1e                	push   $0x1e
  jmp alltraps
80106209:	e9 9c f9 ff ff       	jmp    80105baa <alltraps>

8010620e <vector31>:
.globl vector31
vector31:
  pushl $0
8010620e:	6a 00                	push   $0x0
  pushl $31
80106210:	6a 1f                	push   $0x1f
  jmp alltraps
80106212:	e9 93 f9 ff ff       	jmp    80105baa <alltraps>

80106217 <vector32>:
.globl vector32
vector32:
  pushl $0
80106217:	6a 00                	push   $0x0
  pushl $32
80106219:	6a 20                	push   $0x20
  jmp alltraps
8010621b:	e9 8a f9 ff ff       	jmp    80105baa <alltraps>

80106220 <vector33>:
.globl vector33
vector33:
  pushl $0
80106220:	6a 00                	push   $0x0
  pushl $33
80106222:	6a 21                	push   $0x21
  jmp alltraps
80106224:	e9 81 f9 ff ff       	jmp    80105baa <alltraps>

80106229 <vector34>:
.globl vector34
vector34:
  pushl $0
80106229:	6a 00                	push   $0x0
  pushl $34
8010622b:	6a 22                	push   $0x22
  jmp alltraps
8010622d:	e9 78 f9 ff ff       	jmp    80105baa <alltraps>

80106232 <vector35>:
.globl vector35
vector35:
  pushl $0
80106232:	6a 00                	push   $0x0
  pushl $35
80106234:	6a 23                	push   $0x23
  jmp alltraps
80106236:	e9 6f f9 ff ff       	jmp    80105baa <alltraps>

8010623b <vector36>:
.globl vector36
vector36:
  pushl $0
8010623b:	6a 00                	push   $0x0
  pushl $36
8010623d:	6a 24                	push   $0x24
  jmp alltraps
8010623f:	e9 66 f9 ff ff       	jmp    80105baa <alltraps>

80106244 <vector37>:
.globl vector37
vector37:
  pushl $0
80106244:	6a 00                	push   $0x0
  pushl $37
80106246:	6a 25                	push   $0x25
  jmp alltraps
80106248:	e9 5d f9 ff ff       	jmp    80105baa <alltraps>

8010624d <vector38>:
.globl vector38
vector38:
  pushl $0
8010624d:	6a 00                	push   $0x0
  pushl $38
8010624f:	6a 26                	push   $0x26
  jmp alltraps
80106251:	e9 54 f9 ff ff       	jmp    80105baa <alltraps>

80106256 <vector39>:
.globl vector39
vector39:
  pushl $0
80106256:	6a 00                	push   $0x0
  pushl $39
80106258:	6a 27                	push   $0x27
  jmp alltraps
8010625a:	e9 4b f9 ff ff       	jmp    80105baa <alltraps>

8010625f <vector40>:
.globl vector40
vector40:
  pushl $0
8010625f:	6a 00                	push   $0x0
  pushl $40
80106261:	6a 28                	push   $0x28
  jmp alltraps
80106263:	e9 42 f9 ff ff       	jmp    80105baa <alltraps>

80106268 <vector41>:
.globl vector41
vector41:
  pushl $0
80106268:	6a 00                	push   $0x0
  pushl $41
8010626a:	6a 29                	push   $0x29
  jmp alltraps
8010626c:	e9 39 f9 ff ff       	jmp    80105baa <alltraps>

80106271 <vector42>:
.globl vector42
vector42:
  pushl $0
80106271:	6a 00                	push   $0x0
  pushl $42
80106273:	6a 2a                	push   $0x2a
  jmp alltraps
80106275:	e9 30 f9 ff ff       	jmp    80105baa <alltraps>

8010627a <vector43>:
.globl vector43
vector43:
  pushl $0
8010627a:	6a 00                	push   $0x0
  pushl $43
8010627c:	6a 2b                	push   $0x2b
  jmp alltraps
8010627e:	e9 27 f9 ff ff       	jmp    80105baa <alltraps>

80106283 <vector44>:
.globl vector44
vector44:
  pushl $0
80106283:	6a 00                	push   $0x0
  pushl $44
80106285:	6a 2c                	push   $0x2c
  jmp alltraps
80106287:	e9 1e f9 ff ff       	jmp    80105baa <alltraps>

8010628c <vector45>:
.globl vector45
vector45:
  pushl $0
8010628c:	6a 00                	push   $0x0
  pushl $45
8010628e:	6a 2d                	push   $0x2d
  jmp alltraps
80106290:	e9 15 f9 ff ff       	jmp    80105baa <alltraps>

80106295 <vector46>:
.globl vector46
vector46:
  pushl $0
80106295:	6a 00                	push   $0x0
  pushl $46
80106297:	6a 2e                	push   $0x2e
  jmp alltraps
80106299:	e9 0c f9 ff ff       	jmp    80105baa <alltraps>

8010629e <vector47>:
.globl vector47
vector47:
  pushl $0
8010629e:	6a 00                	push   $0x0
  pushl $47
801062a0:	6a 2f                	push   $0x2f
  jmp alltraps
801062a2:	e9 03 f9 ff ff       	jmp    80105baa <alltraps>

801062a7 <vector48>:
.globl vector48
vector48:
  pushl $0
801062a7:	6a 00                	push   $0x0
  pushl $48
801062a9:	6a 30                	push   $0x30
  jmp alltraps
801062ab:	e9 fa f8 ff ff       	jmp    80105baa <alltraps>

801062b0 <vector49>:
.globl vector49
vector49:
  pushl $0
801062b0:	6a 00                	push   $0x0
  pushl $49
801062b2:	6a 31                	push   $0x31
  jmp alltraps
801062b4:	e9 f1 f8 ff ff       	jmp    80105baa <alltraps>

801062b9 <vector50>:
.globl vector50
vector50:
  pushl $0
801062b9:	6a 00                	push   $0x0
  pushl $50
801062bb:	6a 32                	push   $0x32
  jmp alltraps
801062bd:	e9 e8 f8 ff ff       	jmp    80105baa <alltraps>

801062c2 <vector51>:
.globl vector51
vector51:
  pushl $0
801062c2:	6a 00                	push   $0x0
  pushl $51
801062c4:	6a 33                	push   $0x33
  jmp alltraps
801062c6:	e9 df f8 ff ff       	jmp    80105baa <alltraps>

801062cb <vector52>:
.globl vector52
vector52:
  pushl $0
801062cb:	6a 00                	push   $0x0
  pushl $52
801062cd:	6a 34                	push   $0x34
  jmp alltraps
801062cf:	e9 d6 f8 ff ff       	jmp    80105baa <alltraps>

801062d4 <vector53>:
.globl vector53
vector53:
  pushl $0
801062d4:	6a 00                	push   $0x0
  pushl $53
801062d6:	6a 35                	push   $0x35
  jmp alltraps
801062d8:	e9 cd f8 ff ff       	jmp    80105baa <alltraps>

801062dd <vector54>:
.globl vector54
vector54:
  pushl $0
801062dd:	6a 00                	push   $0x0
  pushl $54
801062df:	6a 36                	push   $0x36
  jmp alltraps
801062e1:	e9 c4 f8 ff ff       	jmp    80105baa <alltraps>

801062e6 <vector55>:
.globl vector55
vector55:
  pushl $0
801062e6:	6a 00                	push   $0x0
  pushl $55
801062e8:	6a 37                	push   $0x37
  jmp alltraps
801062ea:	e9 bb f8 ff ff       	jmp    80105baa <alltraps>

801062ef <vector56>:
.globl vector56
vector56:
  pushl $0
801062ef:	6a 00                	push   $0x0
  pushl $56
801062f1:	6a 38                	push   $0x38
  jmp alltraps
801062f3:	e9 b2 f8 ff ff       	jmp    80105baa <alltraps>

801062f8 <vector57>:
.globl vector57
vector57:
  pushl $0
801062f8:	6a 00                	push   $0x0
  pushl $57
801062fa:	6a 39                	push   $0x39
  jmp alltraps
801062fc:	e9 a9 f8 ff ff       	jmp    80105baa <alltraps>

80106301 <vector58>:
.globl vector58
vector58:
  pushl $0
80106301:	6a 00                	push   $0x0
  pushl $58
80106303:	6a 3a                	push   $0x3a
  jmp alltraps
80106305:	e9 a0 f8 ff ff       	jmp    80105baa <alltraps>

8010630a <vector59>:
.globl vector59
vector59:
  pushl $0
8010630a:	6a 00                	push   $0x0
  pushl $59
8010630c:	6a 3b                	push   $0x3b
  jmp alltraps
8010630e:	e9 97 f8 ff ff       	jmp    80105baa <alltraps>

80106313 <vector60>:
.globl vector60
vector60:
  pushl $0
80106313:	6a 00                	push   $0x0
  pushl $60
80106315:	6a 3c                	push   $0x3c
  jmp alltraps
80106317:	e9 8e f8 ff ff       	jmp    80105baa <alltraps>

8010631c <vector61>:
.globl vector61
vector61:
  pushl $0
8010631c:	6a 00                	push   $0x0
  pushl $61
8010631e:	6a 3d                	push   $0x3d
  jmp alltraps
80106320:	e9 85 f8 ff ff       	jmp    80105baa <alltraps>

80106325 <vector62>:
.globl vector62
vector62:
  pushl $0
80106325:	6a 00                	push   $0x0
  pushl $62
80106327:	6a 3e                	push   $0x3e
  jmp alltraps
80106329:	e9 7c f8 ff ff       	jmp    80105baa <alltraps>

8010632e <vector63>:
.globl vector63
vector63:
  pushl $0
8010632e:	6a 00                	push   $0x0
  pushl $63
80106330:	6a 3f                	push   $0x3f
  jmp alltraps
80106332:	e9 73 f8 ff ff       	jmp    80105baa <alltraps>

80106337 <vector64>:
.globl vector64
vector64:
  pushl $0
80106337:	6a 00                	push   $0x0
  pushl $64
80106339:	6a 40                	push   $0x40
  jmp alltraps
8010633b:	e9 6a f8 ff ff       	jmp    80105baa <alltraps>

80106340 <vector65>:
.globl vector65
vector65:
  pushl $0
80106340:	6a 00                	push   $0x0
  pushl $65
80106342:	6a 41                	push   $0x41
  jmp alltraps
80106344:	e9 61 f8 ff ff       	jmp    80105baa <alltraps>

80106349 <vector66>:
.globl vector66
vector66:
  pushl $0
80106349:	6a 00                	push   $0x0
  pushl $66
8010634b:	6a 42                	push   $0x42
  jmp alltraps
8010634d:	e9 58 f8 ff ff       	jmp    80105baa <alltraps>

80106352 <vector67>:
.globl vector67
vector67:
  pushl $0
80106352:	6a 00                	push   $0x0
  pushl $67
80106354:	6a 43                	push   $0x43
  jmp alltraps
80106356:	e9 4f f8 ff ff       	jmp    80105baa <alltraps>

8010635b <vector68>:
.globl vector68
vector68:
  pushl $0
8010635b:	6a 00                	push   $0x0
  pushl $68
8010635d:	6a 44                	push   $0x44
  jmp alltraps
8010635f:	e9 46 f8 ff ff       	jmp    80105baa <alltraps>

80106364 <vector69>:
.globl vector69
vector69:
  pushl $0
80106364:	6a 00                	push   $0x0
  pushl $69
80106366:	6a 45                	push   $0x45
  jmp alltraps
80106368:	e9 3d f8 ff ff       	jmp    80105baa <alltraps>

8010636d <vector70>:
.globl vector70
vector70:
  pushl $0
8010636d:	6a 00                	push   $0x0
  pushl $70
8010636f:	6a 46                	push   $0x46
  jmp alltraps
80106371:	e9 34 f8 ff ff       	jmp    80105baa <alltraps>

80106376 <vector71>:
.globl vector71
vector71:
  pushl $0
80106376:	6a 00                	push   $0x0
  pushl $71
80106378:	6a 47                	push   $0x47
  jmp alltraps
8010637a:	e9 2b f8 ff ff       	jmp    80105baa <alltraps>

8010637f <vector72>:
.globl vector72
vector72:
  pushl $0
8010637f:	6a 00                	push   $0x0
  pushl $72
80106381:	6a 48                	push   $0x48
  jmp alltraps
80106383:	e9 22 f8 ff ff       	jmp    80105baa <alltraps>

80106388 <vector73>:
.globl vector73
vector73:
  pushl $0
80106388:	6a 00                	push   $0x0
  pushl $73
8010638a:	6a 49                	push   $0x49
  jmp alltraps
8010638c:	e9 19 f8 ff ff       	jmp    80105baa <alltraps>

80106391 <vector74>:
.globl vector74
vector74:
  pushl $0
80106391:	6a 00                	push   $0x0
  pushl $74
80106393:	6a 4a                	push   $0x4a
  jmp alltraps
80106395:	e9 10 f8 ff ff       	jmp    80105baa <alltraps>

8010639a <vector75>:
.globl vector75
vector75:
  pushl $0
8010639a:	6a 00                	push   $0x0
  pushl $75
8010639c:	6a 4b                	push   $0x4b
  jmp alltraps
8010639e:	e9 07 f8 ff ff       	jmp    80105baa <alltraps>

801063a3 <vector76>:
.globl vector76
vector76:
  pushl $0
801063a3:	6a 00                	push   $0x0
  pushl $76
801063a5:	6a 4c                	push   $0x4c
  jmp alltraps
801063a7:	e9 fe f7 ff ff       	jmp    80105baa <alltraps>

801063ac <vector77>:
.globl vector77
vector77:
  pushl $0
801063ac:	6a 00                	push   $0x0
  pushl $77
801063ae:	6a 4d                	push   $0x4d
  jmp alltraps
801063b0:	e9 f5 f7 ff ff       	jmp    80105baa <alltraps>

801063b5 <vector78>:
.globl vector78
vector78:
  pushl $0
801063b5:	6a 00                	push   $0x0
  pushl $78
801063b7:	6a 4e                	push   $0x4e
  jmp alltraps
801063b9:	e9 ec f7 ff ff       	jmp    80105baa <alltraps>

801063be <vector79>:
.globl vector79
vector79:
  pushl $0
801063be:	6a 00                	push   $0x0
  pushl $79
801063c0:	6a 4f                	push   $0x4f
  jmp alltraps
801063c2:	e9 e3 f7 ff ff       	jmp    80105baa <alltraps>

801063c7 <vector80>:
.globl vector80
vector80:
  pushl $0
801063c7:	6a 00                	push   $0x0
  pushl $80
801063c9:	6a 50                	push   $0x50
  jmp alltraps
801063cb:	e9 da f7 ff ff       	jmp    80105baa <alltraps>

801063d0 <vector81>:
.globl vector81
vector81:
  pushl $0
801063d0:	6a 00                	push   $0x0
  pushl $81
801063d2:	6a 51                	push   $0x51
  jmp alltraps
801063d4:	e9 d1 f7 ff ff       	jmp    80105baa <alltraps>

801063d9 <vector82>:
.globl vector82
vector82:
  pushl $0
801063d9:	6a 00                	push   $0x0
  pushl $82
801063db:	6a 52                	push   $0x52
  jmp alltraps
801063dd:	e9 c8 f7 ff ff       	jmp    80105baa <alltraps>

801063e2 <vector83>:
.globl vector83
vector83:
  pushl $0
801063e2:	6a 00                	push   $0x0
  pushl $83
801063e4:	6a 53                	push   $0x53
  jmp alltraps
801063e6:	e9 bf f7 ff ff       	jmp    80105baa <alltraps>

801063eb <vector84>:
.globl vector84
vector84:
  pushl $0
801063eb:	6a 00                	push   $0x0
  pushl $84
801063ed:	6a 54                	push   $0x54
  jmp alltraps
801063ef:	e9 b6 f7 ff ff       	jmp    80105baa <alltraps>

801063f4 <vector85>:
.globl vector85
vector85:
  pushl $0
801063f4:	6a 00                	push   $0x0
  pushl $85
801063f6:	6a 55                	push   $0x55
  jmp alltraps
801063f8:	e9 ad f7 ff ff       	jmp    80105baa <alltraps>

801063fd <vector86>:
.globl vector86
vector86:
  pushl $0
801063fd:	6a 00                	push   $0x0
  pushl $86
801063ff:	6a 56                	push   $0x56
  jmp alltraps
80106401:	e9 a4 f7 ff ff       	jmp    80105baa <alltraps>

80106406 <vector87>:
.globl vector87
vector87:
  pushl $0
80106406:	6a 00                	push   $0x0
  pushl $87
80106408:	6a 57                	push   $0x57
  jmp alltraps
8010640a:	e9 9b f7 ff ff       	jmp    80105baa <alltraps>

8010640f <vector88>:
.globl vector88
vector88:
  pushl $0
8010640f:	6a 00                	push   $0x0
  pushl $88
80106411:	6a 58                	push   $0x58
  jmp alltraps
80106413:	e9 92 f7 ff ff       	jmp    80105baa <alltraps>

80106418 <vector89>:
.globl vector89
vector89:
  pushl $0
80106418:	6a 00                	push   $0x0
  pushl $89
8010641a:	6a 59                	push   $0x59
  jmp alltraps
8010641c:	e9 89 f7 ff ff       	jmp    80105baa <alltraps>

80106421 <vector90>:
.globl vector90
vector90:
  pushl $0
80106421:	6a 00                	push   $0x0
  pushl $90
80106423:	6a 5a                	push   $0x5a
  jmp alltraps
80106425:	e9 80 f7 ff ff       	jmp    80105baa <alltraps>

8010642a <vector91>:
.globl vector91
vector91:
  pushl $0
8010642a:	6a 00                	push   $0x0
  pushl $91
8010642c:	6a 5b                	push   $0x5b
  jmp alltraps
8010642e:	e9 77 f7 ff ff       	jmp    80105baa <alltraps>

80106433 <vector92>:
.globl vector92
vector92:
  pushl $0
80106433:	6a 00                	push   $0x0
  pushl $92
80106435:	6a 5c                	push   $0x5c
  jmp alltraps
80106437:	e9 6e f7 ff ff       	jmp    80105baa <alltraps>

8010643c <vector93>:
.globl vector93
vector93:
  pushl $0
8010643c:	6a 00                	push   $0x0
  pushl $93
8010643e:	6a 5d                	push   $0x5d
  jmp alltraps
80106440:	e9 65 f7 ff ff       	jmp    80105baa <alltraps>

80106445 <vector94>:
.globl vector94
vector94:
  pushl $0
80106445:	6a 00                	push   $0x0
  pushl $94
80106447:	6a 5e                	push   $0x5e
  jmp alltraps
80106449:	e9 5c f7 ff ff       	jmp    80105baa <alltraps>

8010644e <vector95>:
.globl vector95
vector95:
  pushl $0
8010644e:	6a 00                	push   $0x0
  pushl $95
80106450:	6a 5f                	push   $0x5f
  jmp alltraps
80106452:	e9 53 f7 ff ff       	jmp    80105baa <alltraps>

80106457 <vector96>:
.globl vector96
vector96:
  pushl $0
80106457:	6a 00                	push   $0x0
  pushl $96
80106459:	6a 60                	push   $0x60
  jmp alltraps
8010645b:	e9 4a f7 ff ff       	jmp    80105baa <alltraps>

80106460 <vector97>:
.globl vector97
vector97:
  pushl $0
80106460:	6a 00                	push   $0x0
  pushl $97
80106462:	6a 61                	push   $0x61
  jmp alltraps
80106464:	e9 41 f7 ff ff       	jmp    80105baa <alltraps>

80106469 <vector98>:
.globl vector98
vector98:
  pushl $0
80106469:	6a 00                	push   $0x0
  pushl $98
8010646b:	6a 62                	push   $0x62
  jmp alltraps
8010646d:	e9 38 f7 ff ff       	jmp    80105baa <alltraps>

80106472 <vector99>:
.globl vector99
vector99:
  pushl $0
80106472:	6a 00                	push   $0x0
  pushl $99
80106474:	6a 63                	push   $0x63
  jmp alltraps
80106476:	e9 2f f7 ff ff       	jmp    80105baa <alltraps>

8010647b <vector100>:
.globl vector100
vector100:
  pushl $0
8010647b:	6a 00                	push   $0x0
  pushl $100
8010647d:	6a 64                	push   $0x64
  jmp alltraps
8010647f:	e9 26 f7 ff ff       	jmp    80105baa <alltraps>

80106484 <vector101>:
.globl vector101
vector101:
  pushl $0
80106484:	6a 00                	push   $0x0
  pushl $101
80106486:	6a 65                	push   $0x65
  jmp alltraps
80106488:	e9 1d f7 ff ff       	jmp    80105baa <alltraps>

8010648d <vector102>:
.globl vector102
vector102:
  pushl $0
8010648d:	6a 00                	push   $0x0
  pushl $102
8010648f:	6a 66                	push   $0x66
  jmp alltraps
80106491:	e9 14 f7 ff ff       	jmp    80105baa <alltraps>

80106496 <vector103>:
.globl vector103
vector103:
  pushl $0
80106496:	6a 00                	push   $0x0
  pushl $103
80106498:	6a 67                	push   $0x67
  jmp alltraps
8010649a:	e9 0b f7 ff ff       	jmp    80105baa <alltraps>

8010649f <vector104>:
.globl vector104
vector104:
  pushl $0
8010649f:	6a 00                	push   $0x0
  pushl $104
801064a1:	6a 68                	push   $0x68
  jmp alltraps
801064a3:	e9 02 f7 ff ff       	jmp    80105baa <alltraps>

801064a8 <vector105>:
.globl vector105
vector105:
  pushl $0
801064a8:	6a 00                	push   $0x0
  pushl $105
801064aa:	6a 69                	push   $0x69
  jmp alltraps
801064ac:	e9 f9 f6 ff ff       	jmp    80105baa <alltraps>

801064b1 <vector106>:
.globl vector106
vector106:
  pushl $0
801064b1:	6a 00                	push   $0x0
  pushl $106
801064b3:	6a 6a                	push   $0x6a
  jmp alltraps
801064b5:	e9 f0 f6 ff ff       	jmp    80105baa <alltraps>

801064ba <vector107>:
.globl vector107
vector107:
  pushl $0
801064ba:	6a 00                	push   $0x0
  pushl $107
801064bc:	6a 6b                	push   $0x6b
  jmp alltraps
801064be:	e9 e7 f6 ff ff       	jmp    80105baa <alltraps>

801064c3 <vector108>:
.globl vector108
vector108:
  pushl $0
801064c3:	6a 00                	push   $0x0
  pushl $108
801064c5:	6a 6c                	push   $0x6c
  jmp alltraps
801064c7:	e9 de f6 ff ff       	jmp    80105baa <alltraps>

801064cc <vector109>:
.globl vector109
vector109:
  pushl $0
801064cc:	6a 00                	push   $0x0
  pushl $109
801064ce:	6a 6d                	push   $0x6d
  jmp alltraps
801064d0:	e9 d5 f6 ff ff       	jmp    80105baa <alltraps>

801064d5 <vector110>:
.globl vector110
vector110:
  pushl $0
801064d5:	6a 00                	push   $0x0
  pushl $110
801064d7:	6a 6e                	push   $0x6e
  jmp alltraps
801064d9:	e9 cc f6 ff ff       	jmp    80105baa <alltraps>

801064de <vector111>:
.globl vector111
vector111:
  pushl $0
801064de:	6a 00                	push   $0x0
  pushl $111
801064e0:	6a 6f                	push   $0x6f
  jmp alltraps
801064e2:	e9 c3 f6 ff ff       	jmp    80105baa <alltraps>

801064e7 <vector112>:
.globl vector112
vector112:
  pushl $0
801064e7:	6a 00                	push   $0x0
  pushl $112
801064e9:	6a 70                	push   $0x70
  jmp alltraps
801064eb:	e9 ba f6 ff ff       	jmp    80105baa <alltraps>

801064f0 <vector113>:
.globl vector113
vector113:
  pushl $0
801064f0:	6a 00                	push   $0x0
  pushl $113
801064f2:	6a 71                	push   $0x71
  jmp alltraps
801064f4:	e9 b1 f6 ff ff       	jmp    80105baa <alltraps>

801064f9 <vector114>:
.globl vector114
vector114:
  pushl $0
801064f9:	6a 00                	push   $0x0
  pushl $114
801064fb:	6a 72                	push   $0x72
  jmp alltraps
801064fd:	e9 a8 f6 ff ff       	jmp    80105baa <alltraps>

80106502 <vector115>:
.globl vector115
vector115:
  pushl $0
80106502:	6a 00                	push   $0x0
  pushl $115
80106504:	6a 73                	push   $0x73
  jmp alltraps
80106506:	e9 9f f6 ff ff       	jmp    80105baa <alltraps>

8010650b <vector116>:
.globl vector116
vector116:
  pushl $0
8010650b:	6a 00                	push   $0x0
  pushl $116
8010650d:	6a 74                	push   $0x74
  jmp alltraps
8010650f:	e9 96 f6 ff ff       	jmp    80105baa <alltraps>

80106514 <vector117>:
.globl vector117
vector117:
  pushl $0
80106514:	6a 00                	push   $0x0
  pushl $117
80106516:	6a 75                	push   $0x75
  jmp alltraps
80106518:	e9 8d f6 ff ff       	jmp    80105baa <alltraps>

8010651d <vector118>:
.globl vector118
vector118:
  pushl $0
8010651d:	6a 00                	push   $0x0
  pushl $118
8010651f:	6a 76                	push   $0x76
  jmp alltraps
80106521:	e9 84 f6 ff ff       	jmp    80105baa <alltraps>

80106526 <vector119>:
.globl vector119
vector119:
  pushl $0
80106526:	6a 00                	push   $0x0
  pushl $119
80106528:	6a 77                	push   $0x77
  jmp alltraps
8010652a:	e9 7b f6 ff ff       	jmp    80105baa <alltraps>

8010652f <vector120>:
.globl vector120
vector120:
  pushl $0
8010652f:	6a 00                	push   $0x0
  pushl $120
80106531:	6a 78                	push   $0x78
  jmp alltraps
80106533:	e9 72 f6 ff ff       	jmp    80105baa <alltraps>

80106538 <vector121>:
.globl vector121
vector121:
  pushl $0
80106538:	6a 00                	push   $0x0
  pushl $121
8010653a:	6a 79                	push   $0x79
  jmp alltraps
8010653c:	e9 69 f6 ff ff       	jmp    80105baa <alltraps>

80106541 <vector122>:
.globl vector122
vector122:
  pushl $0
80106541:	6a 00                	push   $0x0
  pushl $122
80106543:	6a 7a                	push   $0x7a
  jmp alltraps
80106545:	e9 60 f6 ff ff       	jmp    80105baa <alltraps>

8010654a <vector123>:
.globl vector123
vector123:
  pushl $0
8010654a:	6a 00                	push   $0x0
  pushl $123
8010654c:	6a 7b                	push   $0x7b
  jmp alltraps
8010654e:	e9 57 f6 ff ff       	jmp    80105baa <alltraps>

80106553 <vector124>:
.globl vector124
vector124:
  pushl $0
80106553:	6a 00                	push   $0x0
  pushl $124
80106555:	6a 7c                	push   $0x7c
  jmp alltraps
80106557:	e9 4e f6 ff ff       	jmp    80105baa <alltraps>

8010655c <vector125>:
.globl vector125
vector125:
  pushl $0
8010655c:	6a 00                	push   $0x0
  pushl $125
8010655e:	6a 7d                	push   $0x7d
  jmp alltraps
80106560:	e9 45 f6 ff ff       	jmp    80105baa <alltraps>

80106565 <vector126>:
.globl vector126
vector126:
  pushl $0
80106565:	6a 00                	push   $0x0
  pushl $126
80106567:	6a 7e                	push   $0x7e
  jmp alltraps
80106569:	e9 3c f6 ff ff       	jmp    80105baa <alltraps>

8010656e <vector127>:
.globl vector127
vector127:
  pushl $0
8010656e:	6a 00                	push   $0x0
  pushl $127
80106570:	6a 7f                	push   $0x7f
  jmp alltraps
80106572:	e9 33 f6 ff ff       	jmp    80105baa <alltraps>

80106577 <vector128>:
.globl vector128
vector128:
  pushl $0
80106577:	6a 00                	push   $0x0
  pushl $128
80106579:	68 80 00 00 00       	push   $0x80
  jmp alltraps
8010657e:	e9 27 f6 ff ff       	jmp    80105baa <alltraps>

80106583 <vector129>:
.globl vector129
vector129:
  pushl $0
80106583:	6a 00                	push   $0x0
  pushl $129
80106585:	68 81 00 00 00       	push   $0x81
  jmp alltraps
8010658a:	e9 1b f6 ff ff       	jmp    80105baa <alltraps>

8010658f <vector130>:
.globl vector130
vector130:
  pushl $0
8010658f:	6a 00                	push   $0x0
  pushl $130
80106591:	68 82 00 00 00       	push   $0x82
  jmp alltraps
80106596:	e9 0f f6 ff ff       	jmp    80105baa <alltraps>

8010659b <vector131>:
.globl vector131
vector131:
  pushl $0
8010659b:	6a 00                	push   $0x0
  pushl $131
8010659d:	68 83 00 00 00       	push   $0x83
  jmp alltraps
801065a2:	e9 03 f6 ff ff       	jmp    80105baa <alltraps>

801065a7 <vector132>:
.globl vector132
vector132:
  pushl $0
801065a7:	6a 00                	push   $0x0
  pushl $132
801065a9:	68 84 00 00 00       	push   $0x84
  jmp alltraps
801065ae:	e9 f7 f5 ff ff       	jmp    80105baa <alltraps>

801065b3 <vector133>:
.globl vector133
vector133:
  pushl $0
801065b3:	6a 00                	push   $0x0
  pushl $133
801065b5:	68 85 00 00 00       	push   $0x85
  jmp alltraps
801065ba:	e9 eb f5 ff ff       	jmp    80105baa <alltraps>

801065bf <vector134>:
.globl vector134
vector134:
  pushl $0
801065bf:	6a 00                	push   $0x0
  pushl $134
801065c1:	68 86 00 00 00       	push   $0x86
  jmp alltraps
801065c6:	e9 df f5 ff ff       	jmp    80105baa <alltraps>

801065cb <vector135>:
.globl vector135
vector135:
  pushl $0
801065cb:	6a 00                	push   $0x0
  pushl $135
801065cd:	68 87 00 00 00       	push   $0x87
  jmp alltraps
801065d2:	e9 d3 f5 ff ff       	jmp    80105baa <alltraps>

801065d7 <vector136>:
.globl vector136
vector136:
  pushl $0
801065d7:	6a 00                	push   $0x0
  pushl $136
801065d9:	68 88 00 00 00       	push   $0x88
  jmp alltraps
801065de:	e9 c7 f5 ff ff       	jmp    80105baa <alltraps>

801065e3 <vector137>:
.globl vector137
vector137:
  pushl $0
801065e3:	6a 00                	push   $0x0
  pushl $137
801065e5:	68 89 00 00 00       	push   $0x89
  jmp alltraps
801065ea:	e9 bb f5 ff ff       	jmp    80105baa <alltraps>

801065ef <vector138>:
.globl vector138
vector138:
  pushl $0
801065ef:	6a 00                	push   $0x0
  pushl $138
801065f1:	68 8a 00 00 00       	push   $0x8a
  jmp alltraps
801065f6:	e9 af f5 ff ff       	jmp    80105baa <alltraps>

801065fb <vector139>:
.globl vector139
vector139:
  pushl $0
801065fb:	6a 00                	push   $0x0
  pushl $139
801065fd:	68 8b 00 00 00       	push   $0x8b
  jmp alltraps
80106602:	e9 a3 f5 ff ff       	jmp    80105baa <alltraps>

80106607 <vector140>:
.globl vector140
vector140:
  pushl $0
80106607:	6a 00                	push   $0x0
  pushl $140
80106609:	68 8c 00 00 00       	push   $0x8c
  jmp alltraps
8010660e:	e9 97 f5 ff ff       	jmp    80105baa <alltraps>

80106613 <vector141>:
.globl vector141
vector141:
  pushl $0
80106613:	6a 00                	push   $0x0
  pushl $141
80106615:	68 8d 00 00 00       	push   $0x8d
  jmp alltraps
8010661a:	e9 8b f5 ff ff       	jmp    80105baa <alltraps>

8010661f <vector142>:
.globl vector142
vector142:
  pushl $0
8010661f:	6a 00                	push   $0x0
  pushl $142
80106621:	68 8e 00 00 00       	push   $0x8e
  jmp alltraps
80106626:	e9 7f f5 ff ff       	jmp    80105baa <alltraps>

8010662b <vector143>:
.globl vector143
vector143:
  pushl $0
8010662b:	6a 00                	push   $0x0
  pushl $143
8010662d:	68 8f 00 00 00       	push   $0x8f
  jmp alltraps
80106632:	e9 73 f5 ff ff       	jmp    80105baa <alltraps>

80106637 <vector144>:
.globl vector144
vector144:
  pushl $0
80106637:	6a 00                	push   $0x0
  pushl $144
80106639:	68 90 00 00 00       	push   $0x90
  jmp alltraps
8010663e:	e9 67 f5 ff ff       	jmp    80105baa <alltraps>

80106643 <vector145>:
.globl vector145
vector145:
  pushl $0
80106643:	6a 00                	push   $0x0
  pushl $145
80106645:	68 91 00 00 00       	push   $0x91
  jmp alltraps
8010664a:	e9 5b f5 ff ff       	jmp    80105baa <alltraps>

8010664f <vector146>:
.globl vector146
vector146:
  pushl $0
8010664f:	6a 00                	push   $0x0
  pushl $146
80106651:	68 92 00 00 00       	push   $0x92
  jmp alltraps
80106656:	e9 4f f5 ff ff       	jmp    80105baa <alltraps>

8010665b <vector147>:
.globl vector147
vector147:
  pushl $0
8010665b:	6a 00                	push   $0x0
  pushl $147
8010665d:	68 93 00 00 00       	push   $0x93
  jmp alltraps
80106662:	e9 43 f5 ff ff       	jmp    80105baa <alltraps>

80106667 <vector148>:
.globl vector148
vector148:
  pushl $0
80106667:	6a 00                	push   $0x0
  pushl $148
80106669:	68 94 00 00 00       	push   $0x94
  jmp alltraps
8010666e:	e9 37 f5 ff ff       	jmp    80105baa <alltraps>

80106673 <vector149>:
.globl vector149
vector149:
  pushl $0
80106673:	6a 00                	push   $0x0
  pushl $149
80106675:	68 95 00 00 00       	push   $0x95
  jmp alltraps
8010667a:	e9 2b f5 ff ff       	jmp    80105baa <alltraps>

8010667f <vector150>:
.globl vector150
vector150:
  pushl $0
8010667f:	6a 00                	push   $0x0
  pushl $150
80106681:	68 96 00 00 00       	push   $0x96
  jmp alltraps
80106686:	e9 1f f5 ff ff       	jmp    80105baa <alltraps>

8010668b <vector151>:
.globl vector151
vector151:
  pushl $0
8010668b:	6a 00                	push   $0x0
  pushl $151
8010668d:	68 97 00 00 00       	push   $0x97
  jmp alltraps
80106692:	e9 13 f5 ff ff       	jmp    80105baa <alltraps>

80106697 <vector152>:
.globl vector152
vector152:
  pushl $0
80106697:	6a 00                	push   $0x0
  pushl $152
80106699:	68 98 00 00 00       	push   $0x98
  jmp alltraps
8010669e:	e9 07 f5 ff ff       	jmp    80105baa <alltraps>

801066a3 <vector153>:
.globl vector153
vector153:
  pushl $0
801066a3:	6a 00                	push   $0x0
  pushl $153
801066a5:	68 99 00 00 00       	push   $0x99
  jmp alltraps
801066aa:	e9 fb f4 ff ff       	jmp    80105baa <alltraps>

801066af <vector154>:
.globl vector154
vector154:
  pushl $0
801066af:	6a 00                	push   $0x0
  pushl $154
801066b1:	68 9a 00 00 00       	push   $0x9a
  jmp alltraps
801066b6:	e9 ef f4 ff ff       	jmp    80105baa <alltraps>

801066bb <vector155>:
.globl vector155
vector155:
  pushl $0
801066bb:	6a 00                	push   $0x0
  pushl $155
801066bd:	68 9b 00 00 00       	push   $0x9b
  jmp alltraps
801066c2:	e9 e3 f4 ff ff       	jmp    80105baa <alltraps>

801066c7 <vector156>:
.globl vector156
vector156:
  pushl $0
801066c7:	6a 00                	push   $0x0
  pushl $156
801066c9:	68 9c 00 00 00       	push   $0x9c
  jmp alltraps
801066ce:	e9 d7 f4 ff ff       	jmp    80105baa <alltraps>

801066d3 <vector157>:
.globl vector157
vector157:
  pushl $0
801066d3:	6a 00                	push   $0x0
  pushl $157
801066d5:	68 9d 00 00 00       	push   $0x9d
  jmp alltraps
801066da:	e9 cb f4 ff ff       	jmp    80105baa <alltraps>

801066df <vector158>:
.globl vector158
vector158:
  pushl $0
801066df:	6a 00                	push   $0x0
  pushl $158
801066e1:	68 9e 00 00 00       	push   $0x9e
  jmp alltraps
801066e6:	e9 bf f4 ff ff       	jmp    80105baa <alltraps>

801066eb <vector159>:
.globl vector159
vector159:
  pushl $0
801066eb:	6a 00                	push   $0x0
  pushl $159
801066ed:	68 9f 00 00 00       	push   $0x9f
  jmp alltraps
801066f2:	e9 b3 f4 ff ff       	jmp    80105baa <alltraps>

801066f7 <vector160>:
.globl vector160
vector160:
  pushl $0
801066f7:	6a 00                	push   $0x0
  pushl $160
801066f9:	68 a0 00 00 00       	push   $0xa0
  jmp alltraps
801066fe:	e9 a7 f4 ff ff       	jmp    80105baa <alltraps>

80106703 <vector161>:
.globl vector161
vector161:
  pushl $0
80106703:	6a 00                	push   $0x0
  pushl $161
80106705:	68 a1 00 00 00       	push   $0xa1
  jmp alltraps
8010670a:	e9 9b f4 ff ff       	jmp    80105baa <alltraps>

8010670f <vector162>:
.globl vector162
vector162:
  pushl $0
8010670f:	6a 00                	push   $0x0
  pushl $162
80106711:	68 a2 00 00 00       	push   $0xa2
  jmp alltraps
80106716:	e9 8f f4 ff ff       	jmp    80105baa <alltraps>

8010671b <vector163>:
.globl vector163
vector163:
  pushl $0
8010671b:	6a 00                	push   $0x0
  pushl $163
8010671d:	68 a3 00 00 00       	push   $0xa3
  jmp alltraps
80106722:	e9 83 f4 ff ff       	jmp    80105baa <alltraps>

80106727 <vector164>:
.globl vector164
vector164:
  pushl $0
80106727:	6a 00                	push   $0x0
  pushl $164
80106729:	68 a4 00 00 00       	push   $0xa4
  jmp alltraps
8010672e:	e9 77 f4 ff ff       	jmp    80105baa <alltraps>

80106733 <vector165>:
.globl vector165
vector165:
  pushl $0
80106733:	6a 00                	push   $0x0
  pushl $165
80106735:	68 a5 00 00 00       	push   $0xa5
  jmp alltraps
8010673a:	e9 6b f4 ff ff       	jmp    80105baa <alltraps>

8010673f <vector166>:
.globl vector166
vector166:
  pushl $0
8010673f:	6a 00                	push   $0x0
  pushl $166
80106741:	68 a6 00 00 00       	push   $0xa6
  jmp alltraps
80106746:	e9 5f f4 ff ff       	jmp    80105baa <alltraps>

8010674b <vector167>:
.globl vector167
vector167:
  pushl $0
8010674b:	6a 00                	push   $0x0
  pushl $167
8010674d:	68 a7 00 00 00       	push   $0xa7
  jmp alltraps
80106752:	e9 53 f4 ff ff       	jmp    80105baa <alltraps>

80106757 <vector168>:
.globl vector168
vector168:
  pushl $0
80106757:	6a 00                	push   $0x0
  pushl $168
80106759:	68 a8 00 00 00       	push   $0xa8
  jmp alltraps
8010675e:	e9 47 f4 ff ff       	jmp    80105baa <alltraps>

80106763 <vector169>:
.globl vector169
vector169:
  pushl $0
80106763:	6a 00                	push   $0x0
  pushl $169
80106765:	68 a9 00 00 00       	push   $0xa9
  jmp alltraps
8010676a:	e9 3b f4 ff ff       	jmp    80105baa <alltraps>

8010676f <vector170>:
.globl vector170
vector170:
  pushl $0
8010676f:	6a 00                	push   $0x0
  pushl $170
80106771:	68 aa 00 00 00       	push   $0xaa
  jmp alltraps
80106776:	e9 2f f4 ff ff       	jmp    80105baa <alltraps>

8010677b <vector171>:
.globl vector171
vector171:
  pushl $0
8010677b:	6a 00                	push   $0x0
  pushl $171
8010677d:	68 ab 00 00 00       	push   $0xab
  jmp alltraps
80106782:	e9 23 f4 ff ff       	jmp    80105baa <alltraps>

80106787 <vector172>:
.globl vector172
vector172:
  pushl $0
80106787:	6a 00                	push   $0x0
  pushl $172
80106789:	68 ac 00 00 00       	push   $0xac
  jmp alltraps
8010678e:	e9 17 f4 ff ff       	jmp    80105baa <alltraps>

80106793 <vector173>:
.globl vector173
vector173:
  pushl $0
80106793:	6a 00                	push   $0x0
  pushl $173
80106795:	68 ad 00 00 00       	push   $0xad
  jmp alltraps
8010679a:	e9 0b f4 ff ff       	jmp    80105baa <alltraps>

8010679f <vector174>:
.globl vector174
vector174:
  pushl $0
8010679f:	6a 00                	push   $0x0
  pushl $174
801067a1:	68 ae 00 00 00       	push   $0xae
  jmp alltraps
801067a6:	e9 ff f3 ff ff       	jmp    80105baa <alltraps>

801067ab <vector175>:
.globl vector175
vector175:
  pushl $0
801067ab:	6a 00                	push   $0x0
  pushl $175
801067ad:	68 af 00 00 00       	push   $0xaf
  jmp alltraps
801067b2:	e9 f3 f3 ff ff       	jmp    80105baa <alltraps>

801067b7 <vector176>:
.globl vector176
vector176:
  pushl $0
801067b7:	6a 00                	push   $0x0
  pushl $176
801067b9:	68 b0 00 00 00       	push   $0xb0
  jmp alltraps
801067be:	e9 e7 f3 ff ff       	jmp    80105baa <alltraps>

801067c3 <vector177>:
.globl vector177
vector177:
  pushl $0
801067c3:	6a 00                	push   $0x0
  pushl $177
801067c5:	68 b1 00 00 00       	push   $0xb1
  jmp alltraps
801067ca:	e9 db f3 ff ff       	jmp    80105baa <alltraps>

801067cf <vector178>:
.globl vector178
vector178:
  pushl $0
801067cf:	6a 00                	push   $0x0
  pushl $178
801067d1:	68 b2 00 00 00       	push   $0xb2
  jmp alltraps
801067d6:	e9 cf f3 ff ff       	jmp    80105baa <alltraps>

801067db <vector179>:
.globl vector179
vector179:
  pushl $0
801067db:	6a 00                	push   $0x0
  pushl $179
801067dd:	68 b3 00 00 00       	push   $0xb3
  jmp alltraps
801067e2:	e9 c3 f3 ff ff       	jmp    80105baa <alltraps>

801067e7 <vector180>:
.globl vector180
vector180:
  pushl $0
801067e7:	6a 00                	push   $0x0
  pushl $180
801067e9:	68 b4 00 00 00       	push   $0xb4
  jmp alltraps
801067ee:	e9 b7 f3 ff ff       	jmp    80105baa <alltraps>

801067f3 <vector181>:
.globl vector181
vector181:
  pushl $0
801067f3:	6a 00                	push   $0x0
  pushl $181
801067f5:	68 b5 00 00 00       	push   $0xb5
  jmp alltraps
801067fa:	e9 ab f3 ff ff       	jmp    80105baa <alltraps>

801067ff <vector182>:
.globl vector182
vector182:
  pushl $0
801067ff:	6a 00                	push   $0x0
  pushl $182
80106801:	68 b6 00 00 00       	push   $0xb6
  jmp alltraps
80106806:	e9 9f f3 ff ff       	jmp    80105baa <alltraps>

8010680b <vector183>:
.globl vector183
vector183:
  pushl $0
8010680b:	6a 00                	push   $0x0
  pushl $183
8010680d:	68 b7 00 00 00       	push   $0xb7
  jmp alltraps
80106812:	e9 93 f3 ff ff       	jmp    80105baa <alltraps>

80106817 <vector184>:
.globl vector184
vector184:
  pushl $0
80106817:	6a 00                	push   $0x0
  pushl $184
80106819:	68 b8 00 00 00       	push   $0xb8
  jmp alltraps
8010681e:	e9 87 f3 ff ff       	jmp    80105baa <alltraps>

80106823 <vector185>:
.globl vector185
vector185:
  pushl $0
80106823:	6a 00                	push   $0x0
  pushl $185
80106825:	68 b9 00 00 00       	push   $0xb9
  jmp alltraps
8010682a:	e9 7b f3 ff ff       	jmp    80105baa <alltraps>

8010682f <vector186>:
.globl vector186
vector186:
  pushl $0
8010682f:	6a 00                	push   $0x0
  pushl $186
80106831:	68 ba 00 00 00       	push   $0xba
  jmp alltraps
80106836:	e9 6f f3 ff ff       	jmp    80105baa <alltraps>

8010683b <vector187>:
.globl vector187
vector187:
  pushl $0
8010683b:	6a 00                	push   $0x0
  pushl $187
8010683d:	68 bb 00 00 00       	push   $0xbb
  jmp alltraps
80106842:	e9 63 f3 ff ff       	jmp    80105baa <alltraps>

80106847 <vector188>:
.globl vector188
vector188:
  pushl $0
80106847:	6a 00                	push   $0x0
  pushl $188
80106849:	68 bc 00 00 00       	push   $0xbc
  jmp alltraps
8010684e:	e9 57 f3 ff ff       	jmp    80105baa <alltraps>

80106853 <vector189>:
.globl vector189
vector189:
  pushl $0
80106853:	6a 00                	push   $0x0
  pushl $189
80106855:	68 bd 00 00 00       	push   $0xbd
  jmp alltraps
8010685a:	e9 4b f3 ff ff       	jmp    80105baa <alltraps>

8010685f <vector190>:
.globl vector190
vector190:
  pushl $0
8010685f:	6a 00                	push   $0x0
  pushl $190
80106861:	68 be 00 00 00       	push   $0xbe
  jmp alltraps
80106866:	e9 3f f3 ff ff       	jmp    80105baa <alltraps>

8010686b <vector191>:
.globl vector191
vector191:
  pushl $0
8010686b:	6a 00                	push   $0x0
  pushl $191
8010686d:	68 bf 00 00 00       	push   $0xbf
  jmp alltraps
80106872:	e9 33 f3 ff ff       	jmp    80105baa <alltraps>

80106877 <vector192>:
.globl vector192
vector192:
  pushl $0
80106877:	6a 00                	push   $0x0
  pushl $192
80106879:	68 c0 00 00 00       	push   $0xc0
  jmp alltraps
8010687e:	e9 27 f3 ff ff       	jmp    80105baa <alltraps>

80106883 <vector193>:
.globl vector193
vector193:
  pushl $0
80106883:	6a 00                	push   $0x0
  pushl $193
80106885:	68 c1 00 00 00       	push   $0xc1
  jmp alltraps
8010688a:	e9 1b f3 ff ff       	jmp    80105baa <alltraps>

8010688f <vector194>:
.globl vector194
vector194:
  pushl $0
8010688f:	6a 00                	push   $0x0
  pushl $194
80106891:	68 c2 00 00 00       	push   $0xc2
  jmp alltraps
80106896:	e9 0f f3 ff ff       	jmp    80105baa <alltraps>

8010689b <vector195>:
.globl vector195
vector195:
  pushl $0
8010689b:	6a 00                	push   $0x0
  pushl $195
8010689d:	68 c3 00 00 00       	push   $0xc3
  jmp alltraps
801068a2:	e9 03 f3 ff ff       	jmp    80105baa <alltraps>

801068a7 <vector196>:
.globl vector196
vector196:
  pushl $0
801068a7:	6a 00                	push   $0x0
  pushl $196
801068a9:	68 c4 00 00 00       	push   $0xc4
  jmp alltraps
801068ae:	e9 f7 f2 ff ff       	jmp    80105baa <alltraps>

801068b3 <vector197>:
.globl vector197
vector197:
  pushl $0
801068b3:	6a 00                	push   $0x0
  pushl $197
801068b5:	68 c5 00 00 00       	push   $0xc5
  jmp alltraps
801068ba:	e9 eb f2 ff ff       	jmp    80105baa <alltraps>

801068bf <vector198>:
.globl vector198
vector198:
  pushl $0
801068bf:	6a 00                	push   $0x0
  pushl $198
801068c1:	68 c6 00 00 00       	push   $0xc6
  jmp alltraps
801068c6:	e9 df f2 ff ff       	jmp    80105baa <alltraps>

801068cb <vector199>:
.globl vector199
vector199:
  pushl $0
801068cb:	6a 00                	push   $0x0
  pushl $199
801068cd:	68 c7 00 00 00       	push   $0xc7
  jmp alltraps
801068d2:	e9 d3 f2 ff ff       	jmp    80105baa <alltraps>

801068d7 <vector200>:
.globl vector200
vector200:
  pushl $0
801068d7:	6a 00                	push   $0x0
  pushl $200
801068d9:	68 c8 00 00 00       	push   $0xc8
  jmp alltraps
801068de:	e9 c7 f2 ff ff       	jmp    80105baa <alltraps>

801068e3 <vector201>:
.globl vector201
vector201:
  pushl $0
801068e3:	6a 00                	push   $0x0
  pushl $201
801068e5:	68 c9 00 00 00       	push   $0xc9
  jmp alltraps
801068ea:	e9 bb f2 ff ff       	jmp    80105baa <alltraps>

801068ef <vector202>:
.globl vector202
vector202:
  pushl $0
801068ef:	6a 00                	push   $0x0
  pushl $202
801068f1:	68 ca 00 00 00       	push   $0xca
  jmp alltraps
801068f6:	e9 af f2 ff ff       	jmp    80105baa <alltraps>

801068fb <vector203>:
.globl vector203
vector203:
  pushl $0
801068fb:	6a 00                	push   $0x0
  pushl $203
801068fd:	68 cb 00 00 00       	push   $0xcb
  jmp alltraps
80106902:	e9 a3 f2 ff ff       	jmp    80105baa <alltraps>

80106907 <vector204>:
.globl vector204
vector204:
  pushl $0
80106907:	6a 00                	push   $0x0
  pushl $204
80106909:	68 cc 00 00 00       	push   $0xcc
  jmp alltraps
8010690e:	e9 97 f2 ff ff       	jmp    80105baa <alltraps>

80106913 <vector205>:
.globl vector205
vector205:
  pushl $0
80106913:	6a 00                	push   $0x0
  pushl $205
80106915:	68 cd 00 00 00       	push   $0xcd
  jmp alltraps
8010691a:	e9 8b f2 ff ff       	jmp    80105baa <alltraps>

8010691f <vector206>:
.globl vector206
vector206:
  pushl $0
8010691f:	6a 00                	push   $0x0
  pushl $206
80106921:	68 ce 00 00 00       	push   $0xce
  jmp alltraps
80106926:	e9 7f f2 ff ff       	jmp    80105baa <alltraps>

8010692b <vector207>:
.globl vector207
vector207:
  pushl $0
8010692b:	6a 00                	push   $0x0
  pushl $207
8010692d:	68 cf 00 00 00       	push   $0xcf
  jmp alltraps
80106932:	e9 73 f2 ff ff       	jmp    80105baa <alltraps>

80106937 <vector208>:
.globl vector208
vector208:
  pushl $0
80106937:	6a 00                	push   $0x0
  pushl $208
80106939:	68 d0 00 00 00       	push   $0xd0
  jmp alltraps
8010693e:	e9 67 f2 ff ff       	jmp    80105baa <alltraps>

80106943 <vector209>:
.globl vector209
vector209:
  pushl $0
80106943:	6a 00                	push   $0x0
  pushl $209
80106945:	68 d1 00 00 00       	push   $0xd1
  jmp alltraps
8010694a:	e9 5b f2 ff ff       	jmp    80105baa <alltraps>

8010694f <vector210>:
.globl vector210
vector210:
  pushl $0
8010694f:	6a 00                	push   $0x0
  pushl $210
80106951:	68 d2 00 00 00       	push   $0xd2
  jmp alltraps
80106956:	e9 4f f2 ff ff       	jmp    80105baa <alltraps>

8010695b <vector211>:
.globl vector211
vector211:
  pushl $0
8010695b:	6a 00                	push   $0x0
  pushl $211
8010695d:	68 d3 00 00 00       	push   $0xd3
  jmp alltraps
80106962:	e9 43 f2 ff ff       	jmp    80105baa <alltraps>

80106967 <vector212>:
.globl vector212
vector212:
  pushl $0
80106967:	6a 00                	push   $0x0
  pushl $212
80106969:	68 d4 00 00 00       	push   $0xd4
  jmp alltraps
8010696e:	e9 37 f2 ff ff       	jmp    80105baa <alltraps>

80106973 <vector213>:
.globl vector213
vector213:
  pushl $0
80106973:	6a 00                	push   $0x0
  pushl $213
80106975:	68 d5 00 00 00       	push   $0xd5
  jmp alltraps
8010697a:	e9 2b f2 ff ff       	jmp    80105baa <alltraps>

8010697f <vector214>:
.globl vector214
vector214:
  pushl $0
8010697f:	6a 00                	push   $0x0
  pushl $214
80106981:	68 d6 00 00 00       	push   $0xd6
  jmp alltraps
80106986:	e9 1f f2 ff ff       	jmp    80105baa <alltraps>

8010698b <vector215>:
.globl vector215
vector215:
  pushl $0
8010698b:	6a 00                	push   $0x0
  pushl $215
8010698d:	68 d7 00 00 00       	push   $0xd7
  jmp alltraps
80106992:	e9 13 f2 ff ff       	jmp    80105baa <alltraps>

80106997 <vector216>:
.globl vector216
vector216:
  pushl $0
80106997:	6a 00                	push   $0x0
  pushl $216
80106999:	68 d8 00 00 00       	push   $0xd8
  jmp alltraps
8010699e:	e9 07 f2 ff ff       	jmp    80105baa <alltraps>

801069a3 <vector217>:
.globl vector217
vector217:
  pushl $0
801069a3:	6a 00                	push   $0x0
  pushl $217
801069a5:	68 d9 00 00 00       	push   $0xd9
  jmp alltraps
801069aa:	e9 fb f1 ff ff       	jmp    80105baa <alltraps>

801069af <vector218>:
.globl vector218
vector218:
  pushl $0
801069af:	6a 00                	push   $0x0
  pushl $218
801069b1:	68 da 00 00 00       	push   $0xda
  jmp alltraps
801069b6:	e9 ef f1 ff ff       	jmp    80105baa <alltraps>

801069bb <vector219>:
.globl vector219
vector219:
  pushl $0
801069bb:	6a 00                	push   $0x0
  pushl $219
801069bd:	68 db 00 00 00       	push   $0xdb
  jmp alltraps
801069c2:	e9 e3 f1 ff ff       	jmp    80105baa <alltraps>

801069c7 <vector220>:
.globl vector220
vector220:
  pushl $0
801069c7:	6a 00                	push   $0x0
  pushl $220
801069c9:	68 dc 00 00 00       	push   $0xdc
  jmp alltraps
801069ce:	e9 d7 f1 ff ff       	jmp    80105baa <alltraps>

801069d3 <vector221>:
.globl vector221
vector221:
  pushl $0
801069d3:	6a 00                	push   $0x0
  pushl $221
801069d5:	68 dd 00 00 00       	push   $0xdd
  jmp alltraps
801069da:	e9 cb f1 ff ff       	jmp    80105baa <alltraps>

801069df <vector222>:
.globl vector222
vector222:
  pushl $0
801069df:	6a 00                	push   $0x0
  pushl $222
801069e1:	68 de 00 00 00       	push   $0xde
  jmp alltraps
801069e6:	e9 bf f1 ff ff       	jmp    80105baa <alltraps>

801069eb <vector223>:
.globl vector223
vector223:
  pushl $0
801069eb:	6a 00                	push   $0x0
  pushl $223
801069ed:	68 df 00 00 00       	push   $0xdf
  jmp alltraps
801069f2:	e9 b3 f1 ff ff       	jmp    80105baa <alltraps>

801069f7 <vector224>:
.globl vector224
vector224:
  pushl $0
801069f7:	6a 00                	push   $0x0
  pushl $224
801069f9:	68 e0 00 00 00       	push   $0xe0
  jmp alltraps
801069fe:	e9 a7 f1 ff ff       	jmp    80105baa <alltraps>

80106a03 <vector225>:
.globl vector225
vector225:
  pushl $0
80106a03:	6a 00                	push   $0x0
  pushl $225
80106a05:	68 e1 00 00 00       	push   $0xe1
  jmp alltraps
80106a0a:	e9 9b f1 ff ff       	jmp    80105baa <alltraps>

80106a0f <vector226>:
.globl vector226
vector226:
  pushl $0
80106a0f:	6a 00                	push   $0x0
  pushl $226
80106a11:	68 e2 00 00 00       	push   $0xe2
  jmp alltraps
80106a16:	e9 8f f1 ff ff       	jmp    80105baa <alltraps>

80106a1b <vector227>:
.globl vector227
vector227:
  pushl $0
80106a1b:	6a 00                	push   $0x0
  pushl $227
80106a1d:	68 e3 00 00 00       	push   $0xe3
  jmp alltraps
80106a22:	e9 83 f1 ff ff       	jmp    80105baa <alltraps>

80106a27 <vector228>:
.globl vector228
vector228:
  pushl $0
80106a27:	6a 00                	push   $0x0
  pushl $228
80106a29:	68 e4 00 00 00       	push   $0xe4
  jmp alltraps
80106a2e:	e9 77 f1 ff ff       	jmp    80105baa <alltraps>

80106a33 <vector229>:
.globl vector229
vector229:
  pushl $0
80106a33:	6a 00                	push   $0x0
  pushl $229
80106a35:	68 e5 00 00 00       	push   $0xe5
  jmp alltraps
80106a3a:	e9 6b f1 ff ff       	jmp    80105baa <alltraps>

80106a3f <vector230>:
.globl vector230
vector230:
  pushl $0
80106a3f:	6a 00                	push   $0x0
  pushl $230
80106a41:	68 e6 00 00 00       	push   $0xe6
  jmp alltraps
80106a46:	e9 5f f1 ff ff       	jmp    80105baa <alltraps>

80106a4b <vector231>:
.globl vector231
vector231:
  pushl $0
80106a4b:	6a 00                	push   $0x0
  pushl $231
80106a4d:	68 e7 00 00 00       	push   $0xe7
  jmp alltraps
80106a52:	e9 53 f1 ff ff       	jmp    80105baa <alltraps>

80106a57 <vector232>:
.globl vector232
vector232:
  pushl $0
80106a57:	6a 00                	push   $0x0
  pushl $232
80106a59:	68 e8 00 00 00       	push   $0xe8
  jmp alltraps
80106a5e:	e9 47 f1 ff ff       	jmp    80105baa <alltraps>

80106a63 <vector233>:
.globl vector233
vector233:
  pushl $0
80106a63:	6a 00                	push   $0x0
  pushl $233
80106a65:	68 e9 00 00 00       	push   $0xe9
  jmp alltraps
80106a6a:	e9 3b f1 ff ff       	jmp    80105baa <alltraps>

80106a6f <vector234>:
.globl vector234
vector234:
  pushl $0
80106a6f:	6a 00                	push   $0x0
  pushl $234
80106a71:	68 ea 00 00 00       	push   $0xea
  jmp alltraps
80106a76:	e9 2f f1 ff ff       	jmp    80105baa <alltraps>

80106a7b <vector235>:
.globl vector235
vector235:
  pushl $0
80106a7b:	6a 00                	push   $0x0
  pushl $235
80106a7d:	68 eb 00 00 00       	push   $0xeb
  jmp alltraps
80106a82:	e9 23 f1 ff ff       	jmp    80105baa <alltraps>

80106a87 <vector236>:
.globl vector236
vector236:
  pushl $0
80106a87:	6a 00                	push   $0x0
  pushl $236
80106a89:	68 ec 00 00 00       	push   $0xec
  jmp alltraps
80106a8e:	e9 17 f1 ff ff       	jmp    80105baa <alltraps>

80106a93 <vector237>:
.globl vector237
vector237:
  pushl $0
80106a93:	6a 00                	push   $0x0
  pushl $237
80106a95:	68 ed 00 00 00       	push   $0xed
  jmp alltraps
80106a9a:	e9 0b f1 ff ff       	jmp    80105baa <alltraps>

80106a9f <vector238>:
.globl vector238
vector238:
  pushl $0
80106a9f:	6a 00                	push   $0x0
  pushl $238
80106aa1:	68 ee 00 00 00       	push   $0xee
  jmp alltraps
80106aa6:	e9 ff f0 ff ff       	jmp    80105baa <alltraps>

80106aab <vector239>:
.globl vector239
vector239:
  pushl $0
80106aab:	6a 00                	push   $0x0
  pushl $239
80106aad:	68 ef 00 00 00       	push   $0xef
  jmp alltraps
80106ab2:	e9 f3 f0 ff ff       	jmp    80105baa <alltraps>

80106ab7 <vector240>:
.globl vector240
vector240:
  pushl $0
80106ab7:	6a 00                	push   $0x0
  pushl $240
80106ab9:	68 f0 00 00 00       	push   $0xf0
  jmp alltraps
80106abe:	e9 e7 f0 ff ff       	jmp    80105baa <alltraps>

80106ac3 <vector241>:
.globl vector241
vector241:
  pushl $0
80106ac3:	6a 00                	push   $0x0
  pushl $241
80106ac5:	68 f1 00 00 00       	push   $0xf1
  jmp alltraps
80106aca:	e9 db f0 ff ff       	jmp    80105baa <alltraps>

80106acf <vector242>:
.globl vector242
vector242:
  pushl $0
80106acf:	6a 00                	push   $0x0
  pushl $242
80106ad1:	68 f2 00 00 00       	push   $0xf2
  jmp alltraps
80106ad6:	e9 cf f0 ff ff       	jmp    80105baa <alltraps>

80106adb <vector243>:
.globl vector243
vector243:
  pushl $0
80106adb:	6a 00                	push   $0x0
  pushl $243
80106add:	68 f3 00 00 00       	push   $0xf3
  jmp alltraps
80106ae2:	e9 c3 f0 ff ff       	jmp    80105baa <alltraps>

80106ae7 <vector244>:
.globl vector244
vector244:
  pushl $0
80106ae7:	6a 00                	push   $0x0
  pushl $244
80106ae9:	68 f4 00 00 00       	push   $0xf4
  jmp alltraps
80106aee:	e9 b7 f0 ff ff       	jmp    80105baa <alltraps>

80106af3 <vector245>:
.globl vector245
vector245:
  pushl $0
80106af3:	6a 00                	push   $0x0
  pushl $245
80106af5:	68 f5 00 00 00       	push   $0xf5
  jmp alltraps
80106afa:	e9 ab f0 ff ff       	jmp    80105baa <alltraps>

80106aff <vector246>:
.globl vector246
vector246:
  pushl $0
80106aff:	6a 00                	push   $0x0
  pushl $246
80106b01:	68 f6 00 00 00       	push   $0xf6
  jmp alltraps
80106b06:	e9 9f f0 ff ff       	jmp    80105baa <alltraps>

80106b0b <vector247>:
.globl vector247
vector247:
  pushl $0
80106b0b:	6a 00                	push   $0x0
  pushl $247
80106b0d:	68 f7 00 00 00       	push   $0xf7
  jmp alltraps
80106b12:	e9 93 f0 ff ff       	jmp    80105baa <alltraps>

80106b17 <vector248>:
.globl vector248
vector248:
  pushl $0
80106b17:	6a 00                	push   $0x0
  pushl $248
80106b19:	68 f8 00 00 00       	push   $0xf8
  jmp alltraps
80106b1e:	e9 87 f0 ff ff       	jmp    80105baa <alltraps>

80106b23 <vector249>:
.globl vector249
vector249:
  pushl $0
80106b23:	6a 00                	push   $0x0
  pushl $249
80106b25:	68 f9 00 00 00       	push   $0xf9
  jmp alltraps
80106b2a:	e9 7b f0 ff ff       	jmp    80105baa <alltraps>

80106b2f <vector250>:
.globl vector250
vector250:
  pushl $0
80106b2f:	6a 00                	push   $0x0
  pushl $250
80106b31:	68 fa 00 00 00       	push   $0xfa
  jmp alltraps
80106b36:	e9 6f f0 ff ff       	jmp    80105baa <alltraps>

80106b3b <vector251>:
.globl vector251
vector251:
  pushl $0
80106b3b:	6a 00                	push   $0x0
  pushl $251
80106b3d:	68 fb 00 00 00       	push   $0xfb
  jmp alltraps
80106b42:	e9 63 f0 ff ff       	jmp    80105baa <alltraps>

80106b47 <vector252>:
.globl vector252
vector252:
  pushl $0
80106b47:	6a 00                	push   $0x0
  pushl $252
80106b49:	68 fc 00 00 00       	push   $0xfc
  jmp alltraps
80106b4e:	e9 57 f0 ff ff       	jmp    80105baa <alltraps>

80106b53 <vector253>:
.globl vector253
vector253:
  pushl $0
80106b53:	6a 00                	push   $0x0
  pushl $253
80106b55:	68 fd 00 00 00       	push   $0xfd
  jmp alltraps
80106b5a:	e9 4b f0 ff ff       	jmp    80105baa <alltraps>

80106b5f <vector254>:
.globl vector254
vector254:
  pushl $0
80106b5f:	6a 00                	push   $0x0
  pushl $254
80106b61:	68 fe 00 00 00       	push   $0xfe
  jmp alltraps
80106b66:	e9 3f f0 ff ff       	jmp    80105baa <alltraps>

80106b6b <vector255>:
.globl vector255
vector255:
  pushl $0
80106b6b:	6a 00                	push   $0x0
  pushl $255
80106b6d:	68 ff 00 00 00       	push   $0xff
  jmp alltraps
80106b72:	e9 33 f0 ff ff       	jmp    80105baa <alltraps>
80106b77:	66 90                	xchg   %ax,%ax
80106b79:	66 90                	xchg   %ax,%ax
80106b7b:	66 90                	xchg   %ax,%ax
80106b7d:	66 90                	xchg   %ax,%ax
80106b7f:	90                   	nop

80106b80 <deallocuvm.part.0>:
// Deallocate user pages to bring the process size from oldsz to
// newsz.  oldsz and newsz need not be page-aligned, nor does newsz
// need to be less than oldsz.  oldsz can be larger than the actual
// process size.  Returns the new process size.
int
deallocuvm(pde_t *pgdir, uint oldsz, uint newsz)
80106b80:	55                   	push   %ebp
80106b81:	89 e5                	mov    %esp,%ebp
80106b83:	57                   	push   %edi
80106b84:	56                   	push   %esi
80106b85:	53                   	push   %ebx
  uint a, pa;

  if(newsz >= oldsz)
    return oldsz;

  a = PGROUNDUP(newsz);
80106b86:	8d 99 ff 0f 00 00    	lea    0xfff(%ecx),%ebx
80106b8c:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
deallocuvm(pde_t *pgdir, uint oldsz, uint newsz)
80106b92:	83 ec 1c             	sub    $0x1c,%esp
  for(; a  < oldsz; a += PGSIZE){
80106b95:	39 d3                	cmp    %edx,%ebx
80106b97:	73 6c                	jae    80106c05 <deallocuvm.part.0+0x85>
80106b99:	89 4d e0             	mov    %ecx,-0x20(%ebp)
80106b9c:	89 c6                	mov    %eax,%esi
80106b9e:	89 d7                	mov    %edx,%edi
80106ba0:	eb 28                	jmp    80106bca <deallocuvm.part.0+0x4a>
80106ba2:	eb 1c                	jmp    80106bc0 <deallocuvm.part.0+0x40>
80106ba4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80106ba8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106baf:	00 
80106bb0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106bb7:	00 
80106bb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106bbf:	00 
    pte = walkpgdir(pgdir, (char*)a, 0);
    if(!pte)
      a = PGADDR(PDX(a) + 1, 0, 0) - PGSIZE;
80106bc0:	8d 5a 01             	lea    0x1(%edx),%ebx
80106bc3:	c1 e3 16             	shl    $0x16,%ebx
  for(; a  < oldsz; a += PGSIZE){
80106bc6:	39 fb                	cmp    %edi,%ebx
80106bc8:	73 38                	jae    80106c02 <deallocuvm.part.0+0x82>
  pde = &pgdir[PDX(va)];
80106bca:	89 da                	mov    %ebx,%edx
80106bcc:	c1 ea 16             	shr    $0x16,%edx
  if(*pde & PTE_P){
80106bcf:	8b 04 96             	mov    (%esi,%edx,4),%eax
80106bd2:	a8 01                	test   $0x1,%al
80106bd4:	74 ea                	je     80106bc0 <deallocuvm.part.0+0x40>
  return &pgtab[PTX(va)];
80106bd6:	89 d9                	mov    %ebx,%ecx
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
80106bd8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  return &pgtab[PTX(va)];
80106bdd:	c1 e9 0a             	shr    $0xa,%ecx
80106be0:	81 e1 fc 0f 00 00    	and    $0xffc,%ecx
80106be6:	8d 84 08 00 00 00 80 	lea    -0x80000000(%eax,%ecx,1),%eax
    if(!pte)
80106bed:	85 c0                	test   %eax,%eax
80106bef:	74 cf                	je     80106bc0 <deallocuvm.part.0+0x40>
    else if((*pte & PTE_P) != 0){
80106bf1:	8b 10                	mov    (%eax),%edx
80106bf3:	f6 c2 01             	test   $0x1,%dl
80106bf6:	75 18                	jne    80106c10 <deallocuvm.part.0+0x90>
  for(; a  < oldsz; a += PGSIZE){
80106bf8:	81 c3 00 10 00 00    	add    $0x1000,%ebx
80106bfe:	39 fb                	cmp    %edi,%ebx
80106c00:	72 c8                	jb     80106bca <deallocuvm.part.0+0x4a>
80106c02:	8b 4d e0             	mov    -0x20(%ebp),%ecx
      kfree(v);
      *pte = 0;
    }
  }
  return newsz;
}
80106c05:	8d 65 f4             	lea    -0xc(%ebp),%esp
80106c08:	89 c8                	mov    %ecx,%eax
80106c0a:	5b                   	pop    %ebx
80106c0b:	5e                   	pop    %esi
80106c0c:	5f                   	pop    %edi
80106c0d:	5d                   	pop    %ebp
80106c0e:	c3                   	ret
80106c0f:	90                   	nop
      if(pa == 0)
80106c10:	81 e2 00 f0 ff ff    	and    $0xfffff000,%edx
80106c16:	74 26                	je     80106c3e <deallocuvm.part.0+0xbe>
      kfree(v);
80106c18:	83 ec 0c             	sub    $0xc,%esp
      char *v = P2V(pa);
80106c1b:	81 c2 00 00 00 80    	add    $0x80000000,%edx
80106c21:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  for(; a  < oldsz; a += PGSIZE){
80106c24:	81 c3 00 10 00 00    	add    $0x1000,%ebx
      kfree(v);
80106c2a:	52                   	push   %edx
80106c2b:	e8 90 ba ff ff       	call   801026c0 <kfree>
      *pte = 0;
80106c30:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  for(; a  < oldsz; a += PGSIZE){
80106c33:	83 c4 10             	add    $0x10,%esp
      *pte = 0;
80106c36:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
80106c3c:	eb 88                	jmp    80106bc6 <deallocuvm.part.0+0x46>
        panic("kfree");
80106c3e:	83 ec 0c             	sub    $0xc,%esp
80106c41:	68 10 77 10 80       	push   $0x80107710
80106c46:	e8 55 97 ff ff       	call   801003a0 <panic>
80106c4b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80106c50 <mappages>:
{
80106c50:	55                   	push   %ebp
80106c51:	89 e5                	mov    %esp,%ebp
80106c53:	57                   	push   %edi
  last = (char*)PGROUNDDOWN(((uint)va) + size - 1);
80106c54:	8d 7c 0a ff          	lea    -0x1(%edx,%ecx,1),%edi
{
80106c58:	56                   	push   %esi
  last = (char*)PGROUNDDOWN(((uint)va) + size - 1);
80106c59:	81 e7 00 f0 ff ff    	and    $0xfffff000,%edi
80106c5f:	89 c6                	mov    %eax,%esi
{
80106c61:	53                   	push   %ebx
  a = (char*)PGROUNDDOWN((uint)va);
80106c62:	89 d3                	mov    %edx,%ebx
80106c64:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
{
80106c6a:	83 ec 1c             	sub    $0x1c,%esp
80106c6d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  last = (char*)PGROUNDDOWN(((uint)va) + size - 1);
80106c70:	89 7d e4             	mov    %edi,-0x1c(%ebp)
80106c73:	29 d9                	sub    %ebx,%ecx
80106c75:	89 4d e0             	mov    %ecx,-0x20(%ebp)
80106c78:	eb 42                	jmp    80106cbc <mappages+0x6c>
80106c7a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  return &pgtab[PTX(va)];
80106c80:	89 da                	mov    %ebx,%edx
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
80106c82:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  return &pgtab[PTX(va)];
80106c87:	c1 ea 0a             	shr    $0xa,%edx
80106c8a:	81 e2 fc 0f 00 00    	and    $0xffc,%edx
80106c90:	8d 94 10 00 00 00 80 	lea    -0x80000000(%eax,%edx,1),%edx
    if((pte = walkpgdir(pgdir, a, 1)) == 0)
80106c97:	85 d2                	test   %edx,%edx
80106c99:	74 6d                	je     80106d08 <mappages+0xb8>
    if(*pte & PTE_P)
80106c9b:	f6 02 01             	testb  $0x1,(%edx)
80106c9e:	0f 85 7e 00 00 00    	jne    80106d22 <mappages+0xd2>
    *pte = pa | perm | PTE_P;
80106ca4:	8b 45 e0             	mov    -0x20(%ebp),%eax
80106ca7:	01 d8                	add    %ebx,%eax
80106ca9:	0b 45 0c             	or     0xc(%ebp),%eax
80106cac:	83 c8 01             	or     $0x1,%eax
80106caf:	89 02                	mov    %eax,(%edx)
    if(a == last)
80106cb1:	3b 5d e4             	cmp    -0x1c(%ebp),%ebx
80106cb4:	74 62                	je     80106d18 <mappages+0xc8>
    a += PGSIZE;
80106cb6:	81 c3 00 10 00 00    	add    $0x1000,%ebx
  pde = &pgdir[PDX(va)];
80106cbc:	89 d8                	mov    %ebx,%eax
80106cbe:	c1 e8 16             	shr    $0x16,%eax
80106cc1:	8d 3c 86             	lea    (%esi,%eax,4),%edi
  if(*pde & PTE_P){
80106cc4:	8b 07                	mov    (%edi),%eax
80106cc6:	a8 01                	test   $0x1,%al
80106cc8:	75 b6                	jne    80106c80 <mappages+0x30>
    if(!alloc || (pgtab = (pte_t*)kalloc()) == 0)
80106cca:	e8 c1 bb ff ff       	call   80102890 <kalloc>
80106ccf:	85 c0                	test   %eax,%eax
80106cd1:	74 35                	je     80106d08 <mappages+0xb8>
    memset(pgtab, 0, PGSIZE);
80106cd3:	83 ec 04             	sub    $0x4,%esp
80106cd6:	68 00 10 00 00       	push   $0x1000
80106cdb:	6a 00                	push   $0x0
80106cdd:	50                   	push   %eax
80106cde:	89 45 dc             	mov    %eax,-0x24(%ebp)
80106ce1:	e8 1a dd ff ff       	call   80104a00 <memset>
    *pde = V2P(pgtab) | PTE_P | PTE_W | PTE_U;
80106ce6:	8b 55 dc             	mov    -0x24(%ebp),%edx
  return &pgtab[PTX(va)];
80106ce9:	83 c4 10             	add    $0x10,%esp
    *pde = V2P(pgtab) | PTE_P | PTE_W | PTE_U;
80106cec:	8d 82 00 00 00 80    	lea    -0x80000000(%edx),%eax
80106cf2:	83 c8 07             	or     $0x7,%eax
80106cf5:	89 07                	mov    %eax,(%edi)
  return &pgtab[PTX(va)];
80106cf7:	89 d8                	mov    %ebx,%eax
80106cf9:	c1 e8 0a             	shr    $0xa,%eax
80106cfc:	25 fc 0f 00 00       	and    $0xffc,%eax
80106d01:	01 c2                	add    %eax,%edx
80106d03:	eb 96                	jmp    80106c9b <mappages+0x4b>
80106d05:	8d 76 00             	lea    0x0(%esi),%esi
}
80106d08:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return -1;
80106d0b:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80106d10:	5b                   	pop    %ebx
80106d11:	5e                   	pop    %esi
80106d12:	5f                   	pop    %edi
80106d13:	5d                   	pop    %ebp
80106d14:	c3                   	ret
80106d15:	8d 76 00             	lea    0x0(%esi),%esi
80106d18:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
80106d1b:	31 c0                	xor    %eax,%eax
}
80106d1d:	5b                   	pop    %ebx
80106d1e:	5e                   	pop    %esi
80106d1f:	5f                   	pop    %edi
80106d20:	5d                   	pop    %ebp
80106d21:	c3                   	ret
      panic("remap");
80106d22:	83 ec 0c             	sub    $0xc,%esp
80106d25:	68 44 79 10 80       	push   $0x80107944
80106d2a:	e8 71 96 ff ff       	call   801003a0 <panic>
80106d2f:	90                   	nop

80106d30 <seginit>:
{
80106d30:	55                   	push   %ebp
80106d31:	89 e5                	mov    %esp,%ebp
80106d33:	83 ec 18             	sub    $0x18,%esp
  c = &cpus[cpuid()];
80106d36:	e8 c5 ce ff ff       	call   80103c00 <cpuid>
  pd[0] = size-1;
80106d3b:	ba 2f 00 00 00       	mov    $0x2f,%edx
  c->gdt[SEG_KCODE] = SEG(STA_X|STA_R, 0, 0xffffffff, 0);
80106d40:	69 c0 b0 00 00 00    	imul   $0xb0,%eax,%eax
80106d46:	c7 80 38 18 11 80 ff 	movl   $0xffff,-0x7feee7c8(%eax)
80106d4d:	ff 00 00 
  c->gdt[SEG_KDATA] = SEG(STA_W, 0, 0xffffffff, 0);
80106d50:	c7 80 40 18 11 80 ff 	movl   $0xffff,-0x7feee7c0(%eax)
80106d57:	ff 00 00 
  c->gdt[SEG_UCODE] = SEG(STA_X|STA_R, 0, 0xffffffff, DPL_USER);
80106d5a:	c7 80 48 18 11 80 ff 	movl   $0xffff,-0x7feee7b8(%eax)
80106d61:	ff 00 00 
  c->gdt[SEG_UDATA] = SEG(STA_W, 0, 0xffffffff, DPL_USER);
80106d64:	c7 80 50 18 11 80 ff 	movl   $0xffff,-0x7feee7b0(%eax)
80106d6b:	ff 00 00 
  c->gdt[SEG_KCODE] = SEG(STA_X|STA_R, 0, 0xffffffff, 0);
80106d6e:	c7 80 3c 18 11 80 00 	movl   $0xcf9a00,-0x7feee7c4(%eax)
80106d75:	9a cf 00 
  c->gdt[SEG_KDATA] = SEG(STA_W, 0, 0xffffffff, 0);
80106d78:	c7 80 44 18 11 80 00 	movl   $0xcf9200,-0x7feee7bc(%eax)
80106d7f:	92 cf 00 
  c->gdt[SEG_UCODE] = SEG(STA_X|STA_R, 0, 0xffffffff, DPL_USER);
80106d82:	c7 80 4c 18 11 80 00 	movl   $0xcffa00,-0x7feee7b4(%eax)
80106d89:	fa cf 00 
  c->gdt[SEG_UDATA] = SEG(STA_W, 0, 0xffffffff, DPL_USER);
80106d8c:	c7 80 54 18 11 80 00 	movl   $0xcff200,-0x7feee7ac(%eax)
80106d93:	f2 cf 00 
  lgdt(c->gdt, sizeof(c->gdt));
80106d96:	05 30 18 11 80       	add    $0x80111830,%eax
80106d9b:	66 89 55 f2          	mov    %dx,-0xe(%ebp)
  pd[1] = (uint)p;
80106d9f:	66 89 45 f4          	mov    %ax,-0xc(%ebp)
  pd[2] = (uint)p >> 16;
80106da3:	c1 e8 10             	shr    $0x10,%eax
80106da6:	66 89 45 f6          	mov    %ax,-0xa(%ebp)
  asm volatile("lgdt (%0)" : : "r" (pd));
80106daa:	8d 45 f2             	lea    -0xe(%ebp),%eax
80106dad:	0f 01 10             	lgdtl  (%eax)
}
80106db0:	c9                   	leave
80106db1:	c3                   	ret
80106db2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80106db8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106dbf:	00 

80106dc0 <switchkvm>:
  lcr3(V2P(kpgdir));   // switch to the kernel page table
80106dc0:	a1 e4 44 11 80       	mov    0x801144e4,%eax
80106dc5:	05 00 00 00 80       	add    $0x80000000,%eax
}

static inline void
lcr3(uint val)
{
  asm volatile("movl %0,%%cr3" : : "r" (val));
80106dca:	0f 22 d8             	mov    %eax,%cr3
}
80106dcd:	c3                   	ret
80106dce:	66 90                	xchg   %ax,%ax

80106dd0 <switchuvm>:
{
80106dd0:	55                   	push   %ebp
80106dd1:	89 e5                	mov    %esp,%ebp
80106dd3:	57                   	push   %edi
80106dd4:	56                   	push   %esi
80106dd5:	53                   	push   %ebx
80106dd6:	83 ec 1c             	sub    $0x1c,%esp
80106dd9:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(p == 0)
80106ddc:	85 db                	test   %ebx,%ebx
80106dde:	0f 84 c9 00 00 00    	je     80106ead <switchuvm+0xdd>
  if(p->kstack == 0)
80106de4:	8b 43 08             	mov    0x8(%ebx),%eax
80106de7:	85 c0                	test   %eax,%eax
80106de9:	0f 84 d8 00 00 00    	je     80106ec7 <switchuvm+0xf7>
  if(p->pgdir == 0)
80106def:	8b 43 04             	mov    0x4(%ebx),%eax
80106df2:	85 c0                	test   %eax,%eax
80106df4:	0f 84 c0 00 00 00    	je     80106eba <switchuvm+0xea>
  pushcli();
80106dfa:	e8 81 d9 ff ff       	call   80104780 <pushcli>
  mycpu()->gdt[SEG_TSS] = SEG16(STS_T32A, &mycpu()->ts,
80106dff:	e8 7c cd ff ff       	call   80103b80 <mycpu>
80106e04:	89 c6                	mov    %eax,%esi
80106e06:	e8 75 cd ff ff       	call   80103b80 <mycpu>
80106e0b:	8d 78 08             	lea    0x8(%eax),%edi
80106e0e:	e8 6d cd ff ff       	call   80103b80 <mycpu>
80106e13:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80106e16:	e8 65 cd ff ff       	call   80103b80 <mycpu>
80106e1b:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
80106e1e:	ba 67 00 00 00       	mov    $0x67,%edx
80106e23:	66 89 be 9a 00 00 00 	mov    %di,0x9a(%esi)
80106e2a:	83 c0 08             	add    $0x8,%eax
80106e2d:	66 89 96 98 00 00 00 	mov    %dx,0x98(%esi)
  mycpu()->ts.iomb = (ushort) 0xFFFF;
80106e34:	bf ff ff ff ff       	mov    $0xffffffff,%edi
  mycpu()->gdt[SEG_TSS] = SEG16(STS_T32A, &mycpu()->ts,
80106e39:	83 c1 08             	add    $0x8,%ecx
80106e3c:	c1 e8 18             	shr    $0x18,%eax
80106e3f:	c1 e9 10             	shr    $0x10,%ecx
80106e42:	88 86 9f 00 00 00    	mov    %al,0x9f(%esi)
80106e48:	88 8e 9c 00 00 00    	mov    %cl,0x9c(%esi)
80106e4e:	b9 99 40 00 00       	mov    $0x4099,%ecx
80106e53:	66 89 8e 9d 00 00 00 	mov    %cx,0x9d(%esi)
  mycpu()->ts.ss0 = SEG_KDATA << 3;
80106e5a:	be 10 00 00 00       	mov    $0x10,%esi
  mycpu()->gdt[SEG_TSS].s = 0;
80106e5f:	e8 1c cd ff ff       	call   80103b80 <mycpu>
80106e64:	80 a0 9d 00 00 00 ef 	andb   $0xef,0x9d(%eax)
  mycpu()->ts.ss0 = SEG_KDATA << 3;
80106e6b:	e8 10 cd ff ff       	call   80103b80 <mycpu>
80106e70:	66 89 70 10          	mov    %si,0x10(%eax)
  mycpu()->ts.esp0 = (uint)p->kstack + KSTACKSIZE;
80106e74:	8b 73 08             	mov    0x8(%ebx),%esi
80106e77:	81 c6 00 10 00 00    	add    $0x1000,%esi
80106e7d:	e8 fe cc ff ff       	call   80103b80 <mycpu>
80106e82:	89 70 0c             	mov    %esi,0xc(%eax)
  mycpu()->ts.iomb = (ushort) 0xFFFF;
80106e85:	e8 f6 cc ff ff       	call   80103b80 <mycpu>
80106e8a:	66 89 78 6e          	mov    %di,0x6e(%eax)
  asm volatile("ltr %0" : : "r" (sel));
80106e8e:	b8 28 00 00 00       	mov    $0x28,%eax
80106e93:	0f 00 d8             	ltr    %eax
  lcr3(V2P(p->pgdir));  // switch to process's address space
80106e96:	8b 43 04             	mov    0x4(%ebx),%eax
80106e99:	05 00 00 00 80       	add    $0x80000000,%eax
  asm volatile("movl %0,%%cr3" : : "r" (val));
80106e9e:	0f 22 d8             	mov    %eax,%cr3
}
80106ea1:	8d 65 f4             	lea    -0xc(%ebp),%esp
80106ea4:	5b                   	pop    %ebx
80106ea5:	5e                   	pop    %esi
80106ea6:	5f                   	pop    %edi
80106ea7:	5d                   	pop    %ebp
  popcli();
80106ea8:	e9 23 d9 ff ff       	jmp    801047d0 <popcli>
    panic("switchuvm: no process");
80106ead:	83 ec 0c             	sub    $0xc,%esp
80106eb0:	68 4a 79 10 80       	push   $0x8010794a
80106eb5:	e8 e6 94 ff ff       	call   801003a0 <panic>
    panic("switchuvm: no pgdir");
80106eba:	83 ec 0c             	sub    $0xc,%esp
80106ebd:	68 75 79 10 80       	push   $0x80107975
80106ec2:	e8 d9 94 ff ff       	call   801003a0 <panic>
    panic("switchuvm: no kstack");
80106ec7:	83 ec 0c             	sub    $0xc,%esp
80106eca:	68 60 79 10 80       	push   $0x80107960
80106ecf:	e8 cc 94 ff ff       	call   801003a0 <panic>
80106ed4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80106ed8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106edf:	00 

80106ee0 <inituvm>:
{
80106ee0:	55                   	push   %ebp
80106ee1:	89 e5                	mov    %esp,%ebp
80106ee3:	57                   	push   %edi
80106ee4:	56                   	push   %esi
80106ee5:	53                   	push   %ebx
80106ee6:	83 ec 1c             	sub    $0x1c,%esp
80106ee9:	8b 45 08             	mov    0x8(%ebp),%eax
80106eec:	8b 75 10             	mov    0x10(%ebp),%esi
80106eef:	8b 7d 0c             	mov    0xc(%ebp),%edi
80106ef2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  if(sz >= PGSIZE)
80106ef5:	81 fe ff 0f 00 00    	cmp    $0xfff,%esi
80106efb:	77 49                	ja     80106f46 <inituvm+0x66>
  mem = kalloc();
80106efd:	e8 8e b9 ff ff       	call   80102890 <kalloc>
  memset(mem, 0, PGSIZE);
80106f02:	83 ec 04             	sub    $0x4,%esp
80106f05:	68 00 10 00 00       	push   $0x1000
  mem = kalloc();
80106f0a:	89 c3                	mov    %eax,%ebx
  memset(mem, 0, PGSIZE);
80106f0c:	6a 00                	push   $0x0
80106f0e:	50                   	push   %eax
80106f0f:	e8 ec da ff ff       	call   80104a00 <memset>
  mappages(pgdir, 0, PGSIZE, V2P(mem), PTE_W|PTE_U);
80106f14:	58                   	pop    %eax
80106f15:	8d 83 00 00 00 80    	lea    -0x80000000(%ebx),%eax
80106f1b:	5a                   	pop    %edx
80106f1c:	6a 06                	push   $0x6
80106f1e:	b9 00 10 00 00       	mov    $0x1000,%ecx
80106f23:	31 d2                	xor    %edx,%edx
80106f25:	50                   	push   %eax
80106f26:	8b 45 e4             	mov    -0x1c(%ebp),%eax
80106f29:	e8 22 fd ff ff       	call   80106c50 <mappages>
  memmove(mem, init, sz);
80106f2e:	83 c4 10             	add    $0x10,%esp
80106f31:	89 75 10             	mov    %esi,0x10(%ebp)
80106f34:	89 7d 0c             	mov    %edi,0xc(%ebp)
80106f37:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
80106f3a:	8d 65 f4             	lea    -0xc(%ebp),%esp
80106f3d:	5b                   	pop    %ebx
80106f3e:	5e                   	pop    %esi
80106f3f:	5f                   	pop    %edi
80106f40:	5d                   	pop    %ebp
  memmove(mem, init, sz);
80106f41:	e9 4a db ff ff       	jmp    80104a90 <memmove>
    panic("inituvm: more than a page");
80106f46:	83 ec 0c             	sub    $0xc,%esp
80106f49:	68 89 79 10 80       	push   $0x80107989
80106f4e:	e8 4d 94 ff ff       	call   801003a0 <panic>
80106f53:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80106f58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106f5f:	00 

80106f60 <loaduvm>:
{
80106f60:	55                   	push   %ebp
80106f61:	89 e5                	mov    %esp,%ebp
80106f63:	57                   	push   %edi
80106f64:	56                   	push   %esi
80106f65:	53                   	push   %ebx
80106f66:	83 ec 0c             	sub    $0xc,%esp
  if((uint) addr % PGSIZE != 0)
80106f69:	8b 75 0c             	mov    0xc(%ebp),%esi
{
80106f6c:	8b 7d 18             	mov    0x18(%ebp),%edi
  if((uint) addr % PGSIZE != 0)
80106f6f:	81 e6 ff 0f 00 00    	and    $0xfff,%esi
80106f75:	0f 85 a2 00 00 00    	jne    8010701d <loaduvm+0xbd>
  for(i = 0; i < sz; i += PGSIZE){
80106f7b:	85 ff                	test   %edi,%edi
80106f7d:	74 7d                	je     80106ffc <loaduvm+0x9c>
80106f7f:	90                   	nop
  pde = &pgdir[PDX(va)];
80106f80:	8b 45 0c             	mov    0xc(%ebp),%eax
  if(*pde & PTE_P){
80106f83:	8b 55 08             	mov    0x8(%ebp),%edx
80106f86:	01 f0                	add    %esi,%eax
  pde = &pgdir[PDX(va)];
80106f88:	89 c1                	mov    %eax,%ecx
80106f8a:	c1 e9 16             	shr    $0x16,%ecx
  if(*pde & PTE_P){
80106f8d:	8b 0c 8a             	mov    (%edx,%ecx,4),%ecx
80106f90:	f6 c1 01             	test   $0x1,%cl
80106f93:	75 13                	jne    80106fa8 <loaduvm+0x48>
      panic("loaduvm: address should exist");
80106f95:	83 ec 0c             	sub    $0xc,%esp
80106f98:	68 a3 79 10 80       	push   $0x801079a3
80106f9d:	e8 fe 93 ff ff       	call   801003a0 <panic>
80106fa2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  return &pgtab[PTX(va)];
80106fa8:	c1 e8 0a             	shr    $0xa,%eax
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
80106fab:	81 e1 00 f0 ff ff    	and    $0xfffff000,%ecx
  return &pgtab[PTX(va)];
80106fb1:	25 fc 0f 00 00       	and    $0xffc,%eax
80106fb6:	8d 8c 01 00 00 00 80 	lea    -0x80000000(%ecx,%eax,1),%ecx
    if((pte = walkpgdir(pgdir, addr+i, 0)) == 0)
80106fbd:	85 c9                	test   %ecx,%ecx
80106fbf:	74 d4                	je     80106f95 <loaduvm+0x35>
    if(sz - i < PGSIZE)
80106fc1:	89 fb                	mov    %edi,%ebx
80106fc3:	b8 00 10 00 00       	mov    $0x1000,%eax
80106fc8:	29 f3                	sub    %esi,%ebx
80106fca:	39 c3                	cmp    %eax,%ebx
80106fcc:	0f 47 d8             	cmova  %eax,%ebx
    if(readi(ip, P2V(pa), offset+i, n) != n)
80106fcf:	53                   	push   %ebx
80106fd0:	8b 45 14             	mov    0x14(%ebp),%eax
80106fd3:	01 f0                	add    %esi,%eax
80106fd5:	50                   	push   %eax
    pa = PTE_ADDR(*pte);
80106fd6:	8b 01                	mov    (%ecx),%eax
80106fd8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
    if(readi(ip, P2V(pa), offset+i, n) != n)
80106fdd:	05 00 00 00 80       	add    $0x80000000,%eax
80106fe2:	50                   	push   %eax
80106fe3:	ff 75 10             	push   0x10(%ebp)
80106fe6:	e8 95 ac ff ff       	call   80101c80 <readi>
80106feb:	83 c4 10             	add    $0x10,%esp
80106fee:	39 d8                	cmp    %ebx,%eax
80106ff0:	75 1e                	jne    80107010 <loaduvm+0xb0>
  for(i = 0; i < sz; i += PGSIZE){
80106ff2:	81 c6 00 10 00 00    	add    $0x1000,%esi
80106ff8:	39 fe                	cmp    %edi,%esi
80106ffa:	72 84                	jb     80106f80 <loaduvm+0x20>
}
80106ffc:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
80106fff:	31 c0                	xor    %eax,%eax
}
80107001:	5b                   	pop    %ebx
80107002:	5e                   	pop    %esi
80107003:	5f                   	pop    %edi
80107004:	5d                   	pop    %ebp
80107005:	c3                   	ret
80107006:	66 90                	xchg   %ax,%ax
80107008:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010700f:	00 
80107010:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return -1;
80107013:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80107018:	5b                   	pop    %ebx
80107019:	5e                   	pop    %esi
8010701a:	5f                   	pop    %edi
8010701b:	5d                   	pop    %ebp
8010701c:	c3                   	ret
    panic("loaduvm: addr must be page aligned");
8010701d:	83 ec 0c             	sub    $0xc,%esp
80107020:	68 a4 7b 10 80       	push   $0x80107ba4
80107025:	e8 76 93 ff ff       	call   801003a0 <panic>
8010702a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80107030 <allocuvm>:
{
80107030:	55                   	push   %ebp
80107031:	89 e5                	mov    %esp,%ebp
80107033:	57                   	push   %edi
80107034:	56                   	push   %esi
80107035:	53                   	push   %ebx
80107036:	83 ec 1c             	sub    $0x1c,%esp
80107039:	8b 75 10             	mov    0x10(%ebp),%esi
  if(newsz >= KERNBASE)
8010703c:	85 f6                	test   %esi,%esi
8010703e:	0f 88 99 00 00 00    	js     801070dd <allocuvm+0xad>
80107044:	89 f2                	mov    %esi,%edx
  if(newsz < oldsz)
80107046:	3b 75 0c             	cmp    0xc(%ebp),%esi
80107049:	0f 82 a1 00 00 00    	jb     801070f0 <allocuvm+0xc0>
  a = PGROUNDUP(oldsz);
8010704f:	8b 45 0c             	mov    0xc(%ebp),%eax
80107052:	05 ff 0f 00 00       	add    $0xfff,%eax
80107057:	25 00 f0 ff ff       	and    $0xfffff000,%eax
8010705c:	89 c7                	mov    %eax,%edi
  for(; a < newsz; a += PGSIZE){
8010705e:	39 f0                	cmp    %esi,%eax
80107060:	0f 83 8d 00 00 00    	jae    801070f3 <allocuvm+0xc3>
80107066:	89 75 e4             	mov    %esi,-0x1c(%ebp)
80107069:	eb 45                	jmp    801070b0 <allocuvm+0x80>
8010706b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    memset(mem, 0, PGSIZE);
80107070:	83 ec 04             	sub    $0x4,%esp
80107073:	68 00 10 00 00       	push   $0x1000
80107078:	6a 00                	push   $0x0
8010707a:	50                   	push   %eax
8010707b:	e8 80 d9 ff ff       	call   80104a00 <memset>
    if(mappages(pgdir, (char*)a, PGSIZE, V2P(mem), PTE_W|PTE_U) < 0){
80107080:	58                   	pop    %eax
80107081:	8d 83 00 00 00 80    	lea    -0x80000000(%ebx),%eax
80107087:	5a                   	pop    %edx
80107088:	6a 06                	push   $0x6
8010708a:	b9 00 10 00 00       	mov    $0x1000,%ecx
8010708f:	89 fa                	mov    %edi,%edx
80107091:	50                   	push   %eax
80107092:	8b 45 08             	mov    0x8(%ebp),%eax
80107095:	e8 b6 fb ff ff       	call   80106c50 <mappages>
8010709a:	83 c4 10             	add    $0x10,%esp
8010709d:	83 f8 ff             	cmp    $0xffffffff,%eax
801070a0:	74 5e                	je     80107100 <allocuvm+0xd0>
  for(; a < newsz; a += PGSIZE){
801070a2:	81 c7 00 10 00 00    	add    $0x1000,%edi
801070a8:	39 f7                	cmp    %esi,%edi
801070aa:	0f 83 88 00 00 00    	jae    80107138 <allocuvm+0x108>
    mem = kalloc();
801070b0:	e8 db b7 ff ff       	call   80102890 <kalloc>
801070b5:	89 c3                	mov    %eax,%ebx
    if(mem == 0){
801070b7:	85 c0                	test   %eax,%eax
801070b9:	75 b5                	jne    80107070 <allocuvm+0x40>
      cprintf("allocuvm out of memory\n");
801070bb:	83 ec 0c             	sub    $0xc,%esp
801070be:	68 c1 79 10 80       	push   $0x801079c1
801070c3:	e8 08 96 ff ff       	call   801006d0 <cprintf>
  if(newsz >= oldsz)
801070c8:	83 c4 10             	add    $0x10,%esp
801070cb:	3b 75 0c             	cmp    0xc(%ebp),%esi
801070ce:	74 0d                	je     801070dd <allocuvm+0xad>
801070d0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
801070d3:	8b 45 08             	mov    0x8(%ebp),%eax
801070d6:	89 f2                	mov    %esi,%edx
801070d8:	e8 a3 fa ff ff       	call   80106b80 <deallocuvm.part.0>
    return 0;
801070dd:	31 d2                	xor    %edx,%edx
}
801070df:	8d 65 f4             	lea    -0xc(%ebp),%esp
801070e2:	89 d0                	mov    %edx,%eax
801070e4:	5b                   	pop    %ebx
801070e5:	5e                   	pop    %esi
801070e6:	5f                   	pop    %edi
801070e7:	5d                   	pop    %ebp
801070e8:	c3                   	ret
801070e9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    return oldsz;
801070f0:	8b 55 0c             	mov    0xc(%ebp),%edx
}
801070f3:	8d 65 f4             	lea    -0xc(%ebp),%esp
801070f6:	89 d0                	mov    %edx,%eax
801070f8:	5b                   	pop    %ebx
801070f9:	5e                   	pop    %esi
801070fa:	5f                   	pop    %edi
801070fb:	5d                   	pop    %ebp
801070fc:	c3                   	ret
801070fd:	8d 76 00             	lea    0x0(%esi),%esi
      cprintf("allocuvm out of memory (2)\n");
80107100:	83 ec 0c             	sub    $0xc,%esp
80107103:	68 d9 79 10 80       	push   $0x801079d9
80107108:	e8 c3 95 ff ff       	call   801006d0 <cprintf>
  if(newsz >= oldsz)
8010710d:	83 c4 10             	add    $0x10,%esp
80107110:	3b 75 0c             	cmp    0xc(%ebp),%esi
80107113:	74 0d                	je     80107122 <allocuvm+0xf2>
80107115:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80107118:	8b 45 08             	mov    0x8(%ebp),%eax
8010711b:	89 f2                	mov    %esi,%edx
8010711d:	e8 5e fa ff ff       	call   80106b80 <deallocuvm.part.0>
      kfree(mem);
80107122:	83 ec 0c             	sub    $0xc,%esp
80107125:	53                   	push   %ebx
80107126:	e8 95 b5 ff ff       	call   801026c0 <kfree>
      return 0;
8010712b:	83 c4 10             	add    $0x10,%esp
    return 0;
8010712e:	31 d2                	xor    %edx,%edx
80107130:	eb ad                	jmp    801070df <allocuvm+0xaf>
80107132:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80107138:	8b 55 e4             	mov    -0x1c(%ebp),%edx
}
8010713b:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010713e:	5b                   	pop    %ebx
8010713f:	5e                   	pop    %esi
80107140:	89 d0                	mov    %edx,%eax
80107142:	5f                   	pop    %edi
80107143:	5d                   	pop    %ebp
80107144:	c3                   	ret
80107145:	8d 76 00             	lea    0x0(%esi),%esi
80107148:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010714f:	00 

80107150 <deallocuvm>:
{
80107150:	55                   	push   %ebp
80107151:	89 e5                	mov    %esp,%ebp
80107153:	8b 55 0c             	mov    0xc(%ebp),%edx
80107156:	8b 4d 10             	mov    0x10(%ebp),%ecx
80107159:	8b 45 08             	mov    0x8(%ebp),%eax
  if(newsz >= oldsz)
8010715c:	39 d1                	cmp    %edx,%ecx
8010715e:	73 10                	jae    80107170 <deallocuvm+0x20>
}
80107160:	5d                   	pop    %ebp
80107161:	e9 1a fa ff ff       	jmp    80106b80 <deallocuvm.part.0>
80107166:	66 90                	xchg   %ax,%ax
80107168:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010716f:	00 
80107170:	89 d0                	mov    %edx,%eax
80107172:	5d                   	pop    %ebp
80107173:	c3                   	ret
80107174:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80107178:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010717f:	00 

80107180 <freevm>:

// Free a page table and all the physical memory pages
// in the user part.
void
freevm(pde_t *pgdir)
{
80107180:	55                   	push   %ebp
80107181:	89 e5                	mov    %esp,%ebp
80107183:	57                   	push   %edi
80107184:	56                   	push   %esi
80107185:	53                   	push   %ebx
80107186:	83 ec 0c             	sub    $0xc,%esp
80107189:	8b 75 08             	mov    0x8(%ebp),%esi
  uint i;

  if(pgdir == 0)
8010718c:	85 f6                	test   %esi,%esi
8010718e:	74 59                	je     801071e9 <freevm+0x69>
  if(newsz >= oldsz)
80107190:	31 c9                	xor    %ecx,%ecx
80107192:	ba 00 00 00 80       	mov    $0x80000000,%edx
80107197:	89 f0                	mov    %esi,%eax
80107199:	89 f3                	mov    %esi,%ebx
8010719b:	e8 e0 f9 ff ff       	call   80106b80 <deallocuvm.part.0>
    panic("freevm: no pgdir");
  deallocuvm(pgdir, KERNBASE, 0);
  for(i = 0; i < NPDENTRIES; i++){
801071a0:	8d be 00 10 00 00    	lea    0x1000(%esi),%edi
801071a6:	eb 0f                	jmp    801071b7 <freevm+0x37>
801071a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801071af:	00 
801071b0:	83 c3 04             	add    $0x4,%ebx
801071b3:	39 fb                	cmp    %edi,%ebx
801071b5:	74 23                	je     801071da <freevm+0x5a>
    if(pgdir[i] & PTE_P){
801071b7:	8b 03                	mov    (%ebx),%eax
801071b9:	a8 01                	test   $0x1,%al
801071bb:	74 f3                	je     801071b0 <freevm+0x30>
      char * v = P2V(PTE_ADDR(pgdir[i]));
801071bd:	25 00 f0 ff ff       	and    $0xfffff000,%eax
      kfree(v);
801071c2:	83 ec 0c             	sub    $0xc,%esp
  for(i = 0; i < NPDENTRIES; i++){
801071c5:	83 c3 04             	add    $0x4,%ebx
      char * v = P2V(PTE_ADDR(pgdir[i]));
801071c8:	05 00 00 00 80       	add    $0x80000000,%eax
      kfree(v);
801071cd:	50                   	push   %eax
801071ce:	e8 ed b4 ff ff       	call   801026c0 <kfree>
801071d3:	83 c4 10             	add    $0x10,%esp
  for(i = 0; i < NPDENTRIES; i++){
801071d6:	39 fb                	cmp    %edi,%ebx
801071d8:	75 dd                	jne    801071b7 <freevm+0x37>
    }
  }
  kfree((char*)pgdir);
801071da:	89 75 08             	mov    %esi,0x8(%ebp)
}
801071dd:	8d 65 f4             	lea    -0xc(%ebp),%esp
801071e0:	5b                   	pop    %ebx
801071e1:	5e                   	pop    %esi
801071e2:	5f                   	pop    %edi
801071e3:	5d                   	pop    %ebp
  kfree((char*)pgdir);
801071e4:	e9 d7 b4 ff ff       	jmp    801026c0 <kfree>
    panic("freevm: no pgdir");
801071e9:	83 ec 0c             	sub    $0xc,%esp
801071ec:	68 f5 79 10 80       	push   $0x801079f5
801071f1:	e8 aa 91 ff ff       	call   801003a0 <panic>
801071f6:	66 90                	xchg   %ax,%ax
801071f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801071ff:	00 

80107200 <setupkvm>:
{
80107200:	55                   	push   %ebp
80107201:	89 e5                	mov    %esp,%ebp
80107203:	56                   	push   %esi
80107204:	53                   	push   %ebx
  if((pgdir = (pde_t*)kalloc()) == 0)
80107205:	e8 86 b6 ff ff       	call   80102890 <kalloc>
8010720a:	85 c0                	test   %eax,%eax
8010720c:	74 5e                	je     8010726c <setupkvm+0x6c>
  memset(pgdir, 0, PGSIZE);
8010720e:	83 ec 04             	sub    $0x4,%esp
80107211:	89 c6                	mov    %eax,%esi
  for(k = kmap; k < &kmap[NELEM(kmap)]; k++)
80107213:	bb 20 a4 10 80       	mov    $0x8010a420,%ebx
  memset(pgdir, 0, PGSIZE);
80107218:	68 00 10 00 00       	push   $0x1000
8010721d:	6a 00                	push   $0x0
8010721f:	50                   	push   %eax
80107220:	e8 db d7 ff ff       	call   80104a00 <memset>
80107225:	83 c4 10             	add    $0x10,%esp
    if(mappages(pgdir, k->virt, k->phys_end - k->phys_start,
80107228:	8b 43 04             	mov    0x4(%ebx),%eax
8010722b:	83 ec 08             	sub    $0x8,%esp
8010722e:	8b 4b 08             	mov    0x8(%ebx),%ecx
80107231:	8b 13                	mov    (%ebx),%edx
80107233:	ff 73 0c             	push   0xc(%ebx)
80107236:	50                   	push   %eax
80107237:	29 c1                	sub    %eax,%ecx
80107239:	89 f0                	mov    %esi,%eax
8010723b:	e8 10 fa ff ff       	call   80106c50 <mappages>
80107240:	83 c4 10             	add    $0x10,%esp
80107243:	83 f8 ff             	cmp    $0xffffffff,%eax
80107246:	74 18                	je     80107260 <setupkvm+0x60>
  for(k = kmap; k < &kmap[NELEM(kmap)]; k++)
80107248:	83 c3 10             	add    $0x10,%ebx
8010724b:	81 fb 60 a4 10 80    	cmp    $0x8010a460,%ebx
80107251:	75 d5                	jne    80107228 <setupkvm+0x28>
}
80107253:	8d 65 f8             	lea    -0x8(%ebp),%esp
80107256:	89 f0                	mov    %esi,%eax
80107258:	5b                   	pop    %ebx
80107259:	5e                   	pop    %esi
8010725a:	5d                   	pop    %ebp
8010725b:	c3                   	ret
8010725c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
      freevm(pgdir);
80107260:	83 ec 0c             	sub    $0xc,%esp
80107263:	56                   	push   %esi
80107264:	e8 17 ff ff ff       	call   80107180 <freevm>
      return 0;
80107269:	83 c4 10             	add    $0x10,%esp
}
8010726c:	8d 65 f8             	lea    -0x8(%ebp),%esp
    return 0;
8010726f:	31 f6                	xor    %esi,%esi
}
80107271:	89 f0                	mov    %esi,%eax
80107273:	5b                   	pop    %ebx
80107274:	5e                   	pop    %esi
80107275:	5d                   	pop    %ebp
80107276:	c3                   	ret
80107277:	90                   	nop
80107278:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010727f:	00 

80107280 <kvmalloc>:
{
80107280:	55                   	push   %ebp
80107281:	89 e5                	mov    %esp,%ebp
80107283:	83 ec 08             	sub    $0x8,%esp
  kpgdir = setupkvm();
80107286:	e8 75 ff ff ff       	call   80107200 <setupkvm>
8010728b:	a3 e4 44 11 80       	mov    %eax,0x801144e4
  lcr3(V2P(kpgdir));   // switch to the kernel page table
80107290:	05 00 00 00 80       	add    $0x80000000,%eax
80107295:	0f 22 d8             	mov    %eax,%cr3
}
80107298:	c9                   	leave
80107299:	c3                   	ret
8010729a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

801072a0 <clearpteu>:

// Clear PTE_U on a page. Used to create an inaccessible
// page beneath the user stack.
void
clearpteu(pde_t *pgdir, char *uva)
{
801072a0:	55                   	push   %ebp
801072a1:	89 e5                	mov    %esp,%ebp
801072a3:	83 ec 08             	sub    $0x8,%esp
801072a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  if(*pde & PTE_P){
801072a9:	8b 55 08             	mov    0x8(%ebp),%edx
  pde = &pgdir[PDX(va)];
801072ac:	89 c1                	mov    %eax,%ecx
801072ae:	c1 e9 16             	shr    $0x16,%ecx
  if(*pde & PTE_P){
801072b1:	8b 14 8a             	mov    (%edx,%ecx,4),%edx
801072b4:	f6 c2 01             	test   $0x1,%dl
801072b7:	75 17                	jne    801072d0 <clearpteu+0x30>
  pte_t *pte;

  pte = walkpgdir(pgdir, uva, 0);
  if(pte == 0)
    panic("clearpteu");
801072b9:	83 ec 0c             	sub    $0xc,%esp
801072bc:	68 06 7a 10 80       	push   $0x80107a06
801072c1:	e8 da 90 ff ff       	call   801003a0 <panic>
801072c6:	66 90                	xchg   %ax,%ax
801072c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801072cf:	00 
  return &pgtab[PTX(va)];
801072d0:	c1 e8 0a             	shr    $0xa,%eax
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
801072d3:	81 e2 00 f0 ff ff    	and    $0xfffff000,%edx
  return &pgtab[PTX(va)];
801072d9:	25 fc 0f 00 00       	and    $0xffc,%eax
801072de:	8d 84 02 00 00 00 80 	lea    -0x80000000(%edx,%eax,1),%eax
  if(pte == 0)
801072e5:	85 c0                	test   %eax,%eax
801072e7:	74 d0                	je     801072b9 <clearpteu+0x19>
  *pte &= ~PTE_U;
801072e9:	83 20 fb             	andl   $0xfffffffb,(%eax)
}
801072ec:	c9                   	leave
801072ed:	c3                   	ret
801072ee:	66 90                	xchg   %ax,%ax

801072f0 <copyuvm>:

// Given a parent process's page table, create a copy
// of it for a child.
pde_t*
copyuvm(pde_t *pgdir, uint sz)
{
801072f0:	55                   	push   %ebp
801072f1:	89 e5                	mov    %esp,%ebp
801072f3:	57                   	push   %edi
801072f4:	56                   	push   %esi
801072f5:	53                   	push   %ebx
801072f6:	83 ec 1c             	sub    $0x1c,%esp
  pde_t *d;
  pte_t *pte;
  uint pa, i, flags;
  char *mem;

  if((d = setupkvm()) == 0)
801072f9:	e8 02 ff ff ff       	call   80107200 <setupkvm>
801072fe:	85 c0                	test   %eax,%eax
80107300:	0f 84 e1 00 00 00    	je     801073e7 <copyuvm+0xf7>
    return 0;
  for(i = 0; i < sz; i += PGSIZE){
80107306:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80107309:	89 c2                	mov    %eax,%edx
8010730b:	85 c9                	test   %ecx,%ecx
8010730d:	0f 84 b5 00 00 00    	je     801073c8 <copyuvm+0xd8>
80107313:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80107316:	31 ff                	xor    %edi,%edi
80107318:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010731f:	00 
  if(*pde & PTE_P){
80107320:	8b 4d 08             	mov    0x8(%ebp),%ecx
  pde = &pgdir[PDX(va)];
80107323:	89 f8                	mov    %edi,%eax
80107325:	c1 e8 16             	shr    $0x16,%eax
  if(*pde & PTE_P){
80107328:	8b 04 81             	mov    (%ecx,%eax,4),%eax
8010732b:	a8 01                	test   $0x1,%al
8010732d:	75 11                	jne    80107340 <copyuvm+0x50>
    if((pte = walkpgdir(pgdir, (void *) i, 0)) == 0)
      panic("copyuvm: pte should exist");
8010732f:	83 ec 0c             	sub    $0xc,%esp
80107332:	68 10 7a 10 80       	push   $0x80107a10
80107337:	e8 64 90 ff ff       	call   801003a0 <panic>
8010733c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  return &pgtab[PTX(va)];
80107340:	89 fa                	mov    %edi,%edx
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
80107342:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  return &pgtab[PTX(va)];
80107347:	c1 ea 0a             	shr    $0xa,%edx
8010734a:	81 e2 fc 0f 00 00    	and    $0xffc,%edx
80107350:	8d 84 10 00 00 00 80 	lea    -0x80000000(%eax,%edx,1),%eax
    if((pte = walkpgdir(pgdir, (void *) i, 0)) == 0)
80107357:	85 c0                	test   %eax,%eax
80107359:	74 d4                	je     8010732f <copyuvm+0x3f>
    if(!(*pte & PTE_P))
8010735b:	8b 30                	mov    (%eax),%esi
8010735d:	f7 c6 01 00 00 00    	test   $0x1,%esi
80107363:	0f 84 98 00 00 00    	je     80107401 <copyuvm+0x111>
      panic("copyuvm: page not present");
    pa = PTE_ADDR(*pte);
    flags = PTE_FLAGS(*pte);
    if((mem = kalloc()) == 0)
80107369:	e8 22 b5 ff ff       	call   80102890 <kalloc>
8010736e:	89 c3                	mov    %eax,%ebx
80107370:	85 c0                	test   %eax,%eax
80107372:	74 64                	je     801073d8 <copyuvm+0xe8>
    pa = PTE_ADDR(*pte);
80107374:	89 f0                	mov    %esi,%eax
      goto bad;
    memmove(mem, (char*)P2V(pa), PGSIZE);
80107376:	83 ec 04             	sub    $0x4,%esp
    flags = PTE_FLAGS(*pte);
80107379:	81 e6 ff 0f 00 00    	and    $0xfff,%esi
    pa = PTE_ADDR(*pte);
8010737f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
    memmove(mem, (char*)P2V(pa), PGSIZE);
80107384:	68 00 10 00 00       	push   $0x1000
80107389:	05 00 00 00 80       	add    $0x80000000,%eax
8010738e:	50                   	push   %eax
8010738f:	53                   	push   %ebx
80107390:	e8 fb d6 ff ff       	call   80104a90 <memmove>
    if(mappages(d, (void*)i, PGSIZE, V2P(mem), flags) < 0) {
80107395:	58                   	pop    %eax
80107396:	8d 83 00 00 00 80    	lea    -0x80000000(%ebx),%eax
8010739c:	5a                   	pop    %edx
8010739d:	56                   	push   %esi
8010739e:	b9 00 10 00 00       	mov    $0x1000,%ecx
801073a3:	89 fa                	mov    %edi,%edx
801073a5:	50                   	push   %eax
801073a6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
801073a9:	e8 a2 f8 ff ff       	call   80106c50 <mappages>
801073ae:	83 c4 10             	add    $0x10,%esp
801073b1:	83 f8 ff             	cmp    $0xffffffff,%eax
801073b4:	74 3a                	je     801073f0 <copyuvm+0x100>
  for(i = 0; i < sz; i += PGSIZE){
801073b6:	81 c7 00 10 00 00    	add    $0x1000,%edi
801073bc:	3b 7d 0c             	cmp    0xc(%ebp),%edi
801073bf:	0f 82 5b ff ff ff    	jb     80107320 <copyuvm+0x30>
801073c5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  return d;

bad:
  freevm(d);
  return 0;
}
801073c8:	8d 65 f4             	lea    -0xc(%ebp),%esp
801073cb:	89 d0                	mov    %edx,%eax
801073cd:	5b                   	pop    %ebx
801073ce:	5e                   	pop    %esi
801073cf:	5f                   	pop    %edi
801073d0:	5d                   	pop    %ebp
801073d1:	c3                   	ret
801073d2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
801073d8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  freevm(d);
801073db:	83 ec 0c             	sub    $0xc,%esp
801073de:	52                   	push   %edx
801073df:	e8 9c fd ff ff       	call   80107180 <freevm>
  return 0;
801073e4:	83 c4 10             	add    $0x10,%esp
    return 0;
801073e7:	31 d2                	xor    %edx,%edx
801073e9:	eb dd                	jmp    801073c8 <copyuvm+0xd8>
801073eb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      kfree(mem);
801073f0:	83 ec 0c             	sub    $0xc,%esp
801073f3:	53                   	push   %ebx
801073f4:	e8 c7 b2 ff ff       	call   801026c0 <kfree>
      goto bad;
801073f9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
801073fc:	83 c4 10             	add    $0x10,%esp
801073ff:	eb da                	jmp    801073db <copyuvm+0xeb>
      panic("copyuvm: page not present");
80107401:	83 ec 0c             	sub    $0xc,%esp
80107404:	68 2a 7a 10 80       	push   $0x80107a2a
80107409:	e8 92 8f ff ff       	call   801003a0 <panic>
8010740e:	66 90                	xchg   %ax,%ax

80107410 <uva2ka>:

//PAGEBREAK!
// Map user virtual address to kernel address.
char*
uva2ka(pde_t *pgdir, char *uva)
{
80107410:	55                   	push   %ebp
80107411:	89 e5                	mov    %esp,%ebp
80107413:	8b 45 0c             	mov    0xc(%ebp),%eax
  if(*pde & PTE_P){
80107416:	8b 55 08             	mov    0x8(%ebp),%edx
  pde = &pgdir[PDX(va)];
80107419:	89 c1                	mov    %eax,%ecx
8010741b:	c1 e9 16             	shr    $0x16,%ecx
  if(*pde & PTE_P){
8010741e:	8b 14 8a             	mov    (%edx,%ecx,4),%edx
80107421:	f6 c2 01             	test   $0x1,%dl
80107424:	0f 84 f0 00 00 00    	je     8010751a <uva2ka.cold>
  return &pgtab[PTX(va)];
8010742a:	c1 e8 0c             	shr    $0xc,%eax
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
8010742d:	81 e2 00 f0 ff ff    	and    $0xfffff000,%edx
  if((*pte & PTE_P) == 0)
    return 0;
  if((*pte & PTE_U) == 0)
    return 0;
  return (char*)P2V(PTE_ADDR(*pte));
}
80107433:	5d                   	pop    %ebp
  return &pgtab[PTX(va)];
80107434:	25 ff 03 00 00       	and    $0x3ff,%eax
  if((*pte & PTE_P) == 0)
80107439:	8b 94 82 00 00 00 80 	mov    -0x80000000(%edx,%eax,4),%edx
  return (char*)P2V(PTE_ADDR(*pte));
80107440:	89 d0                	mov    %edx,%eax
80107442:	f7 d2                	not    %edx
80107444:	25 00 f0 ff ff       	and    $0xfffff000,%eax
80107449:	05 00 00 00 80       	add    $0x80000000,%eax
8010744e:	83 e2 05             	and    $0x5,%edx
80107451:	ba 00 00 00 00       	mov    $0x0,%edx
80107456:	0f 45 c2             	cmovne %edx,%eax
}
80107459:	c3                   	ret
8010745a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80107460 <copyout>:
// Copy len bytes from p to user address va in page table pgdir.
// Most useful when pgdir is not the current page table.
// uva2ka ensures this only works for PTE_U pages.
int
copyout(pde_t *pgdir, uint va, void *p, uint len)
{
80107460:	55                   	push   %ebp
80107461:	89 e5                	mov    %esp,%ebp
80107463:	57                   	push   %edi
80107464:	56                   	push   %esi
80107465:	53                   	push   %ebx
80107466:	83 ec 0c             	sub    $0xc,%esp
80107469:	8b 75 14             	mov    0x14(%ebp),%esi
8010746c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
8010746f:	8b 55 10             	mov    0x10(%ebp),%edx
  char *buf, *pa0;
  uint n, va0;

  buf = (char*)p;
  while(len > 0){
80107472:	85 f6                	test   %esi,%esi
80107474:	75 49                	jne    801074bf <copyout+0x5f>
80107476:	e9 95 00 00 00       	jmp    80107510 <copyout+0xb0>
8010747b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  return (char*)P2V(PTE_ADDR(*pte));
80107480:	25 00 f0 ff ff       	and    $0xfffff000,%eax
    va0 = (uint)PGROUNDDOWN(va);
    pa0 = uva2ka(pgdir, (char*)va0);
    if(pa0 == 0)
80107485:	05 00 00 00 80       	add    $0x80000000,%eax
8010748a:	74 6e                	je     801074fa <copyout+0x9a>
      return -1;
    n = PGSIZE - (va - va0);
8010748c:	89 fb                	mov    %edi,%ebx
8010748e:	29 cb                	sub    %ecx,%ebx
80107490:	81 c3 00 10 00 00    	add    $0x1000,%ebx
    if(n > len)
80107496:	39 f3                	cmp    %esi,%ebx
80107498:	0f 47 de             	cmova  %esi,%ebx
      n = len;
    memmove(pa0 + (va - va0), buf, n);
8010749b:	29 f9                	sub    %edi,%ecx
8010749d:	83 ec 04             	sub    $0x4,%esp
801074a0:	01 c8                	add    %ecx,%eax
801074a2:	53                   	push   %ebx
801074a3:	52                   	push   %edx
801074a4:	89 55 10             	mov    %edx,0x10(%ebp)
801074a7:	50                   	push   %eax
801074a8:	e8 e3 d5 ff ff       	call   80104a90 <memmove>
    len -= n;
    buf += n;
801074ad:	8b 55 10             	mov    0x10(%ebp),%edx
    va = va0 + PGSIZE;
801074b0:	8d 8f 00 10 00 00    	lea    0x1000(%edi),%ecx
  while(len > 0){
801074b6:	83 c4 10             	add    $0x10,%esp
    buf += n;
801074b9:	01 da                	add    %ebx,%edx
  while(len > 0){
801074bb:	29 de                	sub    %ebx,%esi
801074bd:	74 51                	je     80107510 <copyout+0xb0>
  if(*pde & PTE_P){
801074bf:	8b 5d 08             	mov    0x8(%ebp),%ebx
  pde = &pgdir[PDX(va)];
801074c2:	89 c8                	mov    %ecx,%eax
    va0 = (uint)PGROUNDDOWN(va);
801074c4:	89 cf                	mov    %ecx,%edi
  pde = &pgdir[PDX(va)];
801074c6:	c1 e8 16             	shr    $0x16,%eax
    va0 = (uint)PGROUNDDOWN(va);
801074c9:	81 e7 00 f0 ff ff    	and    $0xfffff000,%edi
  if(*pde & PTE_P){
801074cf:	8b 04 83             	mov    (%ebx,%eax,4),%eax
801074d2:	a8 01                	test   $0x1,%al
801074d4:	0f 84 47 00 00 00    	je     80107521 <copyout.cold>
  return &pgtab[PTX(va)];
801074da:	89 fb                	mov    %edi,%ebx
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
801074dc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  return &pgtab[PTX(va)];
801074e1:	c1 eb 0c             	shr    $0xc,%ebx
801074e4:	81 e3 ff 03 00 00    	and    $0x3ff,%ebx
  if((*pte & PTE_P) == 0)
801074ea:	8b 84 98 00 00 00 80 	mov    -0x80000000(%eax,%ebx,4),%eax
  if((*pte & PTE_U) == 0)
801074f1:	89 c3                	mov    %eax,%ebx
801074f3:	f7 d3                	not    %ebx
801074f5:	83 e3 05             	and    $0x5,%ebx
801074f8:	74 86                	je     80107480 <copyout+0x20>
  }
  return 0;
}
801074fa:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return -1;
801074fd:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80107502:	5b                   	pop    %ebx
80107503:	5e                   	pop    %esi
80107504:	5f                   	pop    %edi
80107505:	5d                   	pop    %ebp
80107506:	c3                   	ret
80107507:	90                   	nop
80107508:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010750f:	00 
80107510:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
80107513:	31 c0                	xor    %eax,%eax
}
80107515:	5b                   	pop    %ebx
80107516:	5e                   	pop    %esi
80107517:	5f                   	pop    %edi
80107518:	5d                   	pop    %ebp
80107519:	c3                   	ret

8010751a <uva2ka.cold>:
  if((*pte & PTE_P) == 0)
8010751a:	a1 00 00 00 00       	mov    0x0,%eax
8010751f:	0f 0b                	ud2

80107521 <copyout.cold>:
80107521:	a1 00 00 00 00       	mov    0x0,%eax
80107526:	0f 0b                	ud2
