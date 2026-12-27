ObjC.import('AppKit'); ObjC.import('WebKit');
function run(a){var wv=$.WKWebView.alloc.initWithFrameConfiguration($.NSMakeRect(0,0,400,300),$.WKWebViewConfiguration.alloc.init);
 var win=$.NSWindow.alloc.initWithContentRectStyleMaskBackingDefer($.NSMakeRect(0,0,400,300),0,2,false);win.contentView=wv;
 var tick=function(){$.NSRunLoop.currentRunLoop.runModeBeforeDate($.NSDefaultRunLoopMode,$.NSDate.dateWithTimeIntervalSinceNow(.1))};
 wv.loadRequest($.NSURLRequest.requestWithURL($.NSURL.URLWithString('http://localhost:8765/_cut/cut.html?'+a[1])));
 var end=Date.now()+14000,t='';while(Date.now()<end){tick();t=ObjC.unwrap(wv.title)||'';if(t=='done'||/^ERR/.test(t))break}if(t!='done')return 'FAIL '+a[1]+' '+t;
 var js=function(s){var r,d=false;wv.evaluateJavaScriptCompletionHandler(s,function(v,e){r=ObjC.unwrap(v);d=true});while(!d)tick();return r};
 a[1].split(',').forEach(function(n){['big','small'].forEach(function(z){var b=js("out['"+n+"']."+z+".split(',')[1]");$.NSData.alloc.initWithBase64EncodedStringOptions(b,0).writeToFileAtomically(a[0]+'/'+n+(z=='small'?'-s':'')+'.jpg',true)});
  $(js("JSON.stringify({w:out['"+n+"'].w,h:out['"+n+"'].h,d:out['"+n+"'].d.map(function(p){return[Math.round(p[0]*1000)/10,Math.round(p[1]*1000)/10]})})")).writeToFileAtomicallyEncodingError(a[0]+'/'+n+'.json',true,4,null)});return 'ok '+a[1]}
