package net.bigpoint.as3toolbox.bitmapclip
{
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   
   public class BitmapClip extends Sprite
   {
      public static const PLAYBACK_FORWARD:uint = 0;
      
      public static const PLAYBACK_YOYO:uint = 1;
      
      protected static var cache:Array;
      
      private static var cacheIDCounter:Array;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         PLAYBACK_FORWARD = 0;
         if(!(_loc1_ && _loc1_))
         {
            PLAYBACK_YOYO = 1;
            if(_loc1_ && BitmapClip)
            {
            }
         }
         §§goto(addr73);
      }
      
      public static const PLAYBACK_BACKWARD:uint = 2;
      
      if(_loc2_ || _loc2_)
      {
         cache = [];
         if(_loc2_ || _loc2_)
         {
            cacheIDCounter = [];
         }
      }
      addr73:
      
      protected var bitmapDataPlayList:Vector.<BCBitmapData>;
      
      protected var _frame:int;
      
      protected var _fps:int = 25;
      
      protected var _cacheID:String;
      
      private var _movieClip:MovieClip;
      
      protected var _mcBounds:Rectangle;
      
      protected var _removeAfterPlay:Boolean;
      
      protected var posX:int;
      
      protected var posY:int;
      
      protected var currentTime:int;
      
      protected var _bitmap:Bitmap;
      
      private var frameTime:int;
      
      protected var _startFrame:int;
      
      protected var _endFrame:int;
      
      internal var _autoDeleteCache:Boolean;
      
      internal var remove:Boolean;
      
      protected var frames:int = 1;
      
      protected var _colorTransform:ColorTransform;
      
      protected var maxFrames:int;
      
      private var playNotation:Boolean;
      
      private var _forward:Boolean = true;
      
      private var _playbackMode:uint = 0;
      
      private var _playOnce:Boolean;
      
      public function BitmapClip(param1:MovieClip, param2:String, param3:int = 25, param4:Boolean = false, param5:Boolean = false, param6:int = 1, param7:int = -1, param8:ColorTransform = null)
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         if(_loc9_ || Boolean(param2))
         {
            this._bitmap = new Bitmap();
            if(_loc9_)
            {
               super();
               if(!_loc10_)
               {
                  this._movieClip = param1;
                  if(_loc9_)
                  {
                     this._cacheID = param2;
                     if(_loc9_)
                     {
                        this.fps = param3;
                        if(_loc9_ || Boolean(param2))
                        {
                           this._removeAfterPlay = param4;
                           if(!_loc10_)
                           {
                              this._autoDeleteCache = param5;
                              if(!(_loc10_ && Boolean(param3)))
                              {
                                 this._startFrame = param6;
                                 if(!(_loc10_ && Boolean(param1)))
                                 {
                                    this._endFrame = param7;
                                    if(_loc10_)
                                    {
                                    }
                                    addr85:
                                    this.addChild(this._bitmap);
                                    if(_loc9_)
                                    {
                                    }
                                    addr114:
                                    this.maxFrames = this._movieClip.framesLoaded;
                                    if(!_loc10_)
                                    {
                                       addr166:
                                       §§push(param7);
                                       if(_loc9_ || Boolean(param3))
                                       {
                                          §§push(-1);
                                          if(!(_loc10_ && Boolean(param3)))
                                          {
                                             §§push(§§pop() == §§pop());
                                             if(!(_loc10_ && Boolean(param2)))
                                             {
                                                §§push(!§§pop());
                                                if(!(_loc10_ && Boolean(param3)))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(!_loc10_)
                                                      {
                                                         §§pop();
                                                         if(_loc10_ && Boolean(this))
                                                         {
                                                         }
                                                      }
                                                   }
                                                }
                                             }
                                             addr176:
                                             if(§§pop())
                                             {
                                                if(_loc9_)
                                                {
                                                }
                                             }
                                          }
                                          addr175:
                                          §§goto(addr176);
                                          §§push(§§pop() > §§pop());
                                       }
                                       §§goto(addr175);
                                       §§push(this.maxFrames);
                                    }
                                 }
                              }
                              this.init();
                              if(_loc9_)
                              {
                                 addr189:
                                 this.addEventListener(Event.ADDED_TO_STAGE,this.handleAddedToStage,false,0,true);
                              }
                           }
                           this.mouseEnabled = false;
                           if(_loc9_)
                           {
                           }
                           §§goto(addr114);
                        }
                        §§goto(addr166);
                        §§push(param7);
                     }
                     this.mouseChildren = false;
                     if(_loc9_)
                     {
                     }
                  }
                  §§goto(addr198);
               }
               throw new Error("endFrame is greater than the number of frames contained in the MovieClip");
            }
            this._colorTransform = param8;
            if(_loc9_)
            {
               §§goto(addr85);
            }
            addr198:
            return;
         }
         if(this._movieClip != null)
         {
            if(_loc9_)
            {
               §§goto(addr85);
            }
            §§goto(addr166);
         }
         §§goto(addr189);
      }
      
      protected static function addBitmapData(param1:String, param2:BCBitmapData) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            cache[param1] = param2;
         }
      }
      
      protected static function search(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(cache[param1] != null)
            {
               if(_loc3_ || BitmapClip)
               {
               }
               §§goto(addr45);
            }
            addr45:
            return §§pop();
            §§push(false);
         }
         §§push(true);
         if(_loc3_ || Boolean(param1))
         {
            return §§pop();
         }
         §§goto(addr45);
      }
      
      public static function clearCache() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            cache = [];
         }
      }
      
      public function get playbackMode() : uint
      {
         return this._playbackMode;
      }
      
      public function set playbackMode(param1:uint) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            this._playbackMode = param1;
         }
         var _loc2_:* = this._playbackMode;
         if(!_loc4_)
         {
            §§push(PLAYBACK_FORWARD);
            if(!(_loc4_ && _loc3_))
            {
               §§goto(addr100);
            }
            addr100:
            §§push(_loc2_);
            if(_loc3_)
            {
               if(§§pop() === §§pop())
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§push(0);
                     if(_loc4_ && Boolean(param1))
                     {
                        addr116:
                     }
                  }
                  §§goto(addr121);
               }
               else
               {
                  §§push(PLAYBACK_BACKWARD);
               }
            }
            if(§§pop() !== §§pop())
            {
               §§push(2);
            }
            addr121:
            switch(§§pop())
            {
               case 0:
                  this._forward = true;
                  if(!_loc3_)
                  {
                     addr42:
                     this._frame = this.bitmapDataPlayList.length - 1;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     break;
                  }
                  addr130:
                  this.updateFrame();
                  break;
               case 1:
                  this._forward = false;
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr42);
                  }
                  §§goto(addr130);
               default:
                  §§goto(addr130);
            }
            return;
            §§push(_loc2_);
         }
         §§push(1);
         if(_loc3_ || Boolean(_loc2_))
         {
            §§goto(addr116);
         }
         §§goto(addr121);
      }
      
      private function handleAddedToStage(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            AnimationManager.initStage(this.stage);
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr75);
         }
         this.removeEventListener(Event.ADDED_TO_STAGE,this.handleAddedToStage);
         if(!_loc3_)
         {
            if(this.playNotation)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this.playNotation = false;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr75);
         }
         this.play();
         addr75:
      }
      
      private function init() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this._movieClip == null)
            {
               if(_loc1_)
               {
                  throw new Error("BitmapClip needs a valid movieClip Object!");
               }
               addr53:
               §§push(this._autoDeleteCache);
            }
            else
            {
               §§push(this.conditionsOk());
               if(_loc1_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                        §§goto(addr53);
                     }
                     addr67:
                     this.flattenDisplayObject(this._movieClip,this._cacheID);
                  }
                  §§goto(addr73);
               }
            }
            if(§§pop())
            {
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr67);
         }
         this.registerCacheID();
         if(!_loc2_)
         {
            §§goto(addr67);
         }
         addr73:
      }
      
      public function clone() : Object
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BitmapClip = new BitmapClip(this._movieClip,this._cacheID,this._fps,this._removeAfterPlay,this._autoDeleteCache,this._startFrame,this._endFrame);
         if(_loc2_ || Boolean(this))
         {
            _loc1_.mouseEnabled = this.mouseEnabled;
            if(_loc2_)
            {
            }
            §§goto(addr73);
         }
         _loc1_.mouseChildren = this.mouseChildren;
         if(_loc2_ || _loc2_)
         {
            _loc1_.playbackMode = this.playbackMode;
         }
         addr73:
         return _loc1_;
      }
      
      protected function handleRemovedFromStageListener(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.stop();
         }
      }
      
      private function flattenDisplayObject(param1:MovieClip, param2:String = null) : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         var _loc8_:BCBitmapData = null;
         var _loc9_:Matrix = null;
         if(_loc10_ || _loc3_)
         {
            if(param1 is MovieClip)
            {
               if(!_loc11_)
               {
                  §§push(this._endFrame);
                  if(!_loc11_)
                  {
                     addr71:
                     §§push(-1);
                     if(_loc10_ || _loc3_)
                     {
                        if(§§pop() != §§pop())
                        {
                           if(_loc10_ || Boolean(param1))
                           {
                           }
                        }
                        else
                        {
                           this.frames = MovieClip(param1).totalFrames;
                           if(_loc11_)
                           {
                           }
                        }
                        addr124:
                        §§push(this._startFrame);
                        if(!_loc11_)
                        {
                           addr128:
                           §§push(int(§§pop() - 1));
                        }
                     }
                     if(§§pop() < §§pop())
                     {
                        if(!(_loc11_ && Boolean(param1)))
                        {
                           throw new Error("endframe is smaller than starframe!");
                        }
                     }
                     else
                     {
                        this.frames = this._endFrame;
                        if(_loc10_ || _loc3_)
                        {
                        }
                     }
                     §§goto(addr124);
                  }
                  var _loc3_:* = §§pop();
                  loop0:
                  while(true)
                  {
                     §§push(_loc3_);
                     loop1:
                     while(true)
                     {
                        §§push(this.frames);
                        while(true)
                        {
                           if(§§pop() >= §§pop())
                           {
                              break loop0;
                           }
                           §§push(§§findproperty(search));
                           §§push(param2 + "_");
                           if(!_loc11_)
                           {
                              §§push(§§pop() + _loc3_);
                           }
                           if(§§pop().search(§§pop()))
                           {
                              if(!(_loc11_ && _loc3_))
                              {
                                 this.bitmapDataPlayList[_loc3_] = cache[param2 + "_" + _loc3_];
                                 if(_loc11_ && Boolean(param1))
                                 {
                                 }
                                 break;
                              }
                              continue loop0;
                           }
                           §§push(_loc3_);
                           if(!_loc11_)
                           {
                              §§push(0);
                              if(_loc11_)
                              {
                                 continue;
                              }
                              if(§§pop() > §§pop())
                              {
                                 if(!_loc11_)
                                 {
                                    MovieClip(param1).gotoAndStop(_loc3_ + 1);
                                    if(_loc10_)
                                    {
                                    }
                                    §§goto(addr361);
                                 }
                                 addr233:
                                 §§push(int(Math.ceil(this._mcBounds.x)));
                                 if(_loc11_)
                                 {
                                 }
                                 _loc7_ = §§pop();
                                 if(!(_loc11_ && Boolean(param2)))
                                 {
                                    addr265:
                                    _loc8_ = new BCBitmapData(_loc4_,_loc5_,true,0);
                                    _loc9_ = new Matrix();
                                    _loc9_.translate(-_loc6_,-_loc7_);
                                    if(!(_loc11_ && Boolean(this)))
                                    {
                                       _loc8_.draw(param1,_loc9_,this._colorTransform);
                                       if(_loc10_ || Boolean(param1))
                                       {
                                          _loc8_.offsetX = _loc6_;
                                          if(_loc10_ || Boolean(this))
                                          {
                                          }
                                       }
                                       addr318:
                                       this.bitmapDataPlayList[_loc3_] = _loc8_;
                                       if(!(_loc11_ && Boolean(this)))
                                       {
                                          if(param2 != null)
                                          {
                                             if(_loc10_)
                                             {
                                             }
                                          }
                                       }
                                       §§push(§§findproperty(addBitmapData));
                                       §§push(param2 + "_");
                                       if(_loc10_)
                                       {
                                          §§push(§§pop() + _loc3_);
                                       }
                                       §§pop().addBitmapData(§§pop(),_loc8_);
                                    }
                                    _loc8_.offsetY = _loc7_;
                                    if(_loc10_)
                                    {
                                    }
                                    §§goto(addr318);
                                 }
                                 else
                                 {
                                    §§goto(addr361);
                                 }
                              }
                              this._mcBounds = param1.getBounds(param1);
                              if(!(_loc11_ && _loc3_))
                              {
                                 §§push(int(Math.ceil(this._mcBounds.width)));
                                 if(!_loc11_)
                                 {
                                    _loc4_ = §§pop();
                                    if(!(_loc11_ && Boolean(this)))
                                    {
                                       §§push(int(Math.ceil(this._mcBounds.height)));
                                       if(_loc10_)
                                       {
                                          _loc5_ = §§pop();
                                          if(!_loc10_)
                                          {
                                             continue loop0;
                                          }
                                          §§goto(addr233);
                                       }
                                    }
                                    break;
                                 }
                                 continue loop1;
                              }
                              §§goto(addr265);
                           }
                           _loc6_ = §§pop();
                           if(_loc10_)
                           {
                              §§push(int(Math.ceil(this._mcBounds.y)));
                              if(!(_loc10_ || Boolean(param1)))
                              {
                                 continue loop1;
                              }
                              §§goto(addr233);
                           }
                           §§goto(addr265);
                           _loc3_++;
                           if(_loc11_)
                           {
                              break;
                           }
                           continue loop0;
                        }
                        this.updateFrame();
                        §§goto(addr361);
                     }
                  }
                  if(_loc10_)
                  {
                     §§goto(addr361);
                  }
                  addr361:
                  this._frame = this._startFrame - 1;
                  if(_loc10_ || Boolean(param2))
                  {
                     break loop2;
                  }
                  return;
               }
               §§push(this._endFrame);
               if(!(_loc11_ && Boolean(param1)))
               {
                  §§goto(addr71);
                  §§push(this._startFrame);
               }
               §§goto(addr128);
            }
            addr118:
            this.bitmapDataPlayList = new Vector.<BCBitmapData>();
            §§goto(addr124);
         }
         MovieClip(param1).gotoAndStop(this._startFrame);
         if(_loc10_)
         {
            §§goto(addr118);
         }
         §§goto(addr124);
      }
      
      public function get framesLoaded() : int
      {
         return this.bitmapDataPlayList.length;
      }
      
      final internal function updateFrame() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BCBitmapData = this.bitmapDataPlayList[int(this._frame)];
         if(!_loc2_)
         {
            if(_loc1_ != null)
            {
               if(!(_loc2_ && _loc2_))
               {
                  this._bitmap.x = _loc1_.offsetX;
                  if(!_loc2_)
                  {
                     this._bitmap.y = _loc1_.offsetY;
                     if(_loc3_)
                     {
                        super.x = this.posX;
                        if(!(_loc2_ && _loc3_))
                        {
                           super.y = this.posY;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr84);
         }
         this._bitmap.bitmapData = _loc1_;
         addr84:
      }
      
      public function get currentFrameBitmap() : Bitmap
      {
         return this._bitmap;
      }
      
      override public function get numChildren() : int
      {
         return super.numChildren - 1;
      }
      
      override public function getChildAt(param1:int) : DisplayObject
      {
         return super.getChildAt(param1 + 1);
      }
      
      override public function getChildIndex(param1:DisplayObject) : int
      {
         return super.getChildIndex(param1) - 1;
      }
      
      public function gotoAndStop(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.stop();
            if(_loc2_)
            {
               this._frame = param1 - 1;
               if(!(_loc3_ && Boolean(this)))
               {
                  if(this._frame > this.bitmapDataPlayList.length - 1)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  else
                  {
                     this.updateFrame();
                  }
               }
            }
            return;
         }
         throw new Error("frameIndex is not valid! 1");
      }
      
      public function gotoAndPlay(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._frame = param1 - 1;
            if(!(_loc2_ && _loc2_))
            {
               if(this._frame > this.bitmapDataPlayList.length - 1)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            this.play();
            return;
         }
         throw new Error("frameIndex is not valid! 2");
      }
      
      public function set frame(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.gotoAndStop(param1);
         }
      }
      
      public function get frame() : int
      {
         return this._frame + 1;
      }
      
      private function nextFrame() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._forward);
            if(!(_loc1_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     this._frame += 1;
                     if(!_loc1_)
                     {
                        §§push(this._frame);
                        if(!(_loc1_ && Boolean(this)))
                        {
                           §§push(this.bitmapDataPlayList.length - 1);
                           if(_loc2_ || _loc1_)
                           {
                              if(§§pop() > §§pop())
                              {
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§push(this._playbackMode);
                                    if(!_loc1_)
                                    {
                                       §§push(PLAYBACK_FORWARD);
                                       if(!_loc1_)
                                       {
                                          §§push(§§pop() == §§pop());
                                          if(!(_loc1_ && Boolean(this)))
                                          {
                                             if(§§pop())
                                             {
                                                if(!(_loc1_ && _loc1_))
                                                {
                                                   §§pop();
                                                   if(_loc2_)
                                                   {
                                                      §§push(this._removeAfterPlay);
                                                      if(_loc2_)
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc2_)
                                                         {
                                                         }
                                                      }
                                                   }
                                                   addr166:
                                                   this._frame = this.bitmapDataPlayList.length - 2;
                                                   if(_loc2_)
                                                   {
                                                      this._forward = false;
                                                      if(_loc1_ && _loc1_)
                                                      {
                                                         addr322:
                                                      }
                                                      addr331:
                                                      this.updateFrame();
                                                   }
                                                   §§goto(addr333);
                                                }
                                             }
                                          }
                                          if(§§pop())
                                          {
                                             if(_loc2_)
                                             {
                                                this.stop();
                                                if(!(_loc1_ && _loc2_))
                                                {
                                                   if(parent != null)
                                                   {
                                                      if(!(_loc1_ && _loc1_))
                                                      {
                                                         parent.removeChild(this);
                                                         if(!_loc2_)
                                                         {
                                                            addr263:
                                                            if(parent != null)
                                                            {
                                                               if(!_loc1_)
                                                               {
                                                                  addr268:
                                                                  parent.removeChild(this);
                                                                  if(_loc1_ && _loc1_)
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr322);
                                                   }
                                                }
                                                §§goto(addr278);
                                             }
                                             §§goto(addr331);
                                          }
                                          else
                                          {
                                             §§push(this._playbackMode);
                                             if(_loc2_ || _loc1_)
                                             {
                                             }
                                             addr284:
                                             §§push(PLAYBACK_YOYO);
                                          }
                                          §§goto(addr333);
                                       }
                                       §§goto(addr285);
                                    }
                                    §§push(PLAYBACK_YOYO);
                                    if(_loc2_)
                                    {
                                       if(§§pop() == §§pop())
                                       {
                                          if(_loc2_ || _loc1_)
                                          {
                                             §§goto(addr166);
                                          }
                                          else
                                          {
                                             §§goto(addr268);
                                          }
                                       }
                                       else
                                       {
                                          §§push(this._playOnce);
                                          if(!_loc1_)
                                          {
                                             if(§§pop())
                                             {
                                                if(!(_loc1_ && _loc1_))
                                                {
                                                   this.remove = true;
                                                   if(!(_loc2_ || _loc2_))
                                                   {
                                                      addr229:
                                                      §§push(this._frame);
                                                   }
                                                   §§goto(addr331);
                                                }
                                                addr278:
                                                return;
                                             }
                                             this._frame = this._startFrame - 1;
                                             if(_loc1_ && Boolean(this))
                                             {
                                             }
                                          }
                                       }
                                       §§goto(addr166);
                                    }
                                    addr285:
                                    if(§§pop() == §§pop())
                                    {
                                       if(_loc2_)
                                       {
                                       }
                                       addr299:
                                       this._forward = true;
                                       if(_loc1_)
                                       {
                                          §§goto(addr322);
                                       }
                                       §§goto(addr331);
                                    }
                                    else
                                    {
                                       addr314:
                                       if(this._playOnce)
                                       {
                                          if(_loc2_)
                                          {
                                             addr317:
                                             this.remove = true;
                                             if(_loc2_)
                                             {
                                                §§goto(addr322);
                                             }
                                             §§goto(addr331);
                                          }
                                       }
                                       else
                                       {
                                          this._frame = this.bitmapDataPlayList.length - 1;
                                          if(_loc2_)
                                          {
                                             §§goto(addr331);
                                          }
                                       }
                                    }
                                    addr333:
                                    return;
                                 }
                              }
                              §§goto(addr331);
                           }
                           addr234:
                           if(§§pop() < §§pop())
                           {
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 §§push(this._removeAfterPlay);
                                 if(_loc1_ && _loc2_)
                                 {
                                 }
                                 §§goto(addr314);
                              }
                              §§goto(addr317);
                           }
                           §§goto(addr331);
                        }
                        §§goto(addr234);
                        §§push(this._startFrame - 1);
                     }
                  }
                  this._frame = this._startFrame;
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr299);
                  }
                  §§goto(addr322);
               }
               else
               {
                  --this._frame;
                  if(!_loc1_)
                  {
                     §§goto(addr229);
                  }
               }
               §§goto(addr331);
            }
            if(§§pop())
            {
               if(_loc2_)
               {
                  this.stop();
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§goto(addr263);
                  }
                  §§goto(addr268);
               }
               §§goto(addr299);
            }
            else
            {
               §§goto(addr284);
               §§push(this._playbackMode);
            }
            §§goto(addr166);
         }
      }
      
      public function play() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(parent != null)
            {
               if(_loc1_ && Boolean(this))
               {
               }
               addr45:
               if(!this.hasEventListener(Event.REMOVED_FROM_STAGE))
               {
                  if(_loc2_)
                  {
                     this.addEventListener(Event.REMOVED_FROM_STAGE,this.handleRemovedFromStageListener);
                     if(_loc1_ && _loc1_)
                     {
                     }
                  }
               }
               AnimationManager.addClip(this);
               if(!_loc1_)
               {
                  AnimationManager.addEnterFrameHandler();
                  if(!_loc1_)
                  {
                     addr81:
                  }
               }
            }
            else
            {
               this.playNotation = true;
            }
            §§goto(addr85);
         }
         this.remove = false;
         if(!_loc1_)
         {
            if(this.bitmapDataPlayList.length > 0)
            {
               if(_loc1_)
               {
               }
               addr85:
               return;
            }
            §§goto(addr81);
         }
         §§goto(addr45);
      }
      
      public function playOnce() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this._playOnce = true;
            if(_loc2_ || _loc1_)
            {
            }
            §§goto(addr40);
         }
         this.play();
         addr40:
      }
      
      public function stop() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.removeEventListener(Event.REMOVED_FROM_STAGE,this.handleRemovedFromStageListener);
            if(!_loc2_)
            {
               this.remove = true;
            }
         }
      }
      
      internal function update(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.currentTime += param1;
         }
         while(this.currentTime > this.frameTime)
         {
            this.currentTime -= this.frameTime;
            if(_loc3_)
            {
               this.nextFrame();
               if(!_loc3_)
               {
                  break;
               }
            }
         }
      }
      
      override public function set x(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.posX = param1;
            if(_loc3_ || _loc2_)
            {
               this.updateFrame();
            }
         }
      }
      
      override public function set y(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.posY = param1;
            if(_loc3_)
            {
            }
            §§goto(addr27);
         }
         this.updateFrame();
         addr27:
      }
      
      override public function get x() : Number
      {
         return this.posX;
      }
      
      override public function get y() : Number
      {
         return this.posY;
      }
      
      public function get cacheID() : String
      {
         return this._cacheID;
      }
      
      internal function unregisterCacheID() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            §§push(cacheIDCounter);
            if(_loc4_ || _loc1_)
            {
               §§push(this._cacheID);
               if(!(_loc5_ && Boolean(this)))
               {
                  if(§§pop()[§§pop()])
                  {
                     if(!_loc5_)
                     {
                        §§push(cacheIDCounter);
                        if(_loc4_ || _loc1_)
                        {
                           var _loc1_:* = §§pop();
                           var _loc2_:*;
                           var _loc3_:* = _loc1_[_loc2_ = this._cacheID] - 1;
                           if(_loc4_)
                           {
                              _loc1_[_loc2_] = _loc3_;
                           }
                           if(_loc4_)
                           {
                           }
                        }
                     }
                     addr91:
                     this.deleteClipCache();
                  }
                  §§goto(addr93);
               }
               §§goto(addr81);
            }
            addr79:
            addr81:
            if(§§pop()[§§pop()] == 0)
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  §§goto(addr91);
               }
            }
            addr93:
            return;
            §§push(this._cacheID);
         }
         §§goto(addr79);
         §§push(cacheIDCounter);
      }
      
      protected function registerCacheID() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || _loc1_)
         {
            §§push(cacheIDCounter);
            if(_loc4_ || Boolean(this))
            {
               addr58:
               §§push(this._cacheID);
               if(_loc4_ || _loc2_)
               {
                  if(!§§pop()[§§pop()])
                  {
                     if(_loc4_)
                     {
                        §§push(cacheIDCounter);
                        if(_loc4_ || _loc3_)
                        {
                        }
                        addr70:
                        var _loc1_:* = §§pop();
                        var _loc2_:*;
                        var _loc3_:* = _loc1_[_loc2_ = this._cacheID] + 1;
                        if(!(_loc5_ && Boolean(_loc3_)))
                        {
                           _loc1_[_loc2_] = _loc3_;
                        }
                     }
                  }
                  addr62:
                  §§goto(addr70);
                  §§push(cacheIDCounter);
               }
               §§pop()[§§pop()] = 0;
               if(_loc4_)
               {
                  §§goto(addr62);
               }
            }
            §§goto(addr58);
            §§push(this._cacheID);
         }
      }
      
      private function deleteClipCache() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = null;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            delete cacheIDCounter[this._cacheID];
         }
         §§push(this._startFrame);
         if(_loc3_ || Boolean(this))
         {
            §§push(int(§§pop() - 1));
         }
         var _loc1_:* = §§pop();
         while(_loc1_ < this.frames)
         {
            §§push(this.cacheID);
            if(_loc3_)
            {
               §§push(§§pop() + "_");
               if(_loc3_ || _loc3_)
               {
                  §§push(§§pop() + _loc1_);
               }
               §§push(§§pop());
            }
            _loc2_ = §§pop();
            if(_loc4_ && Boolean(this))
            {
               continue;
            }
            §§push(cache);
            if(_loc3_)
            {
               addr99:
               §§push(_loc2_);
               if(!_loc4_)
               {
                  (§§pop()[§§pop()] as BCBitmapData).dispose();
                  if(_loc3_ || _loc1_)
                  {
                     §§push(cache);
                  }
                  break;
               }
               delete §§pop()[§§pop()];
               if(!(_loc3_ || _loc3_))
               {
                  break;
               }
               _loc1_++;
               if(_loc4_ && Boolean(this))
               {
                  break;
               }
               continue;
            }
            §§goto(addr99);
            §§push(_loc2_);
         }
      }
      
      public function set fps(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._fps = param1;
            if(_loc2_ || _loc2_)
            {
               this.frameTime = 1000 / this._fps;
            }
         }
      }
      
      public function get fps() : int
      {
         return this._fps;
      }
      
      public function set removeAfterPlay(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._removeAfterPlay = param1;
         }
      }
      
      public function get removeAfterPlay() : Boolean
      {
         return this._removeAfterPlay;
      }
      
      protected function conditionsOk() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._endFrame);
            if(_loc1_)
            {
               §§push(this.maxFrames);
               if(_loc1_ || _loc2_)
               {
                  if(§§pop() > §§pop())
                  {
                     if(_loc1_ || _loc1_)
                     {
                        throw new Error("endFrame exceeds total frames of the movieclip!");
                     }
                  }
                  else
                  {
                     §§push(this._startFrame);
                  }
               }
               §§goto(addr45);
            }
            addr45:
            if(§§pop() < §§pop())
            {
               if(_loc1_ || _loc2_)
               {
               }
            }
            else
            {
               §§push(this._cacheID);
               if(_loc1_)
               {
                  §§push(§§pop() == null);
                  if(_loc1_ || Boolean(this))
                  {
                     if(!§§pop())
                     {
                        if(_loc1_)
                        {
                        }
                        §§goto(addr118);
                     }
                     addr110:
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                        }
                     }
                     addr118:
                     return §§pop();
                     §§push(true);
                  }
                  §§pop();
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(this._cacheID);
                  }
               }
               §§push(§§pop().length == 0);
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr110);
               }
               §§goto(addr118);
            }
            throw new Error("BitmapClip needs a valid cacheID");
            §§push(1);
         }
         throw new Error("startFrame must be 1 or higher!");
      }
   }
}

