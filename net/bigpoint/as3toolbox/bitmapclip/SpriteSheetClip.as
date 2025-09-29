package net.bigpoint.as3toolbox.bitmapclip
{
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class SpriteSheetClip extends BitmapClip
   {
      private var spritesheet:BitmapData;
      
      private var tileDimensions:Vector.<Rectangle>;
      
      private var rect:Rectangle;
      
      public function SpriteSheetClip(param1:BitmapData, param2:String, param3:Vector.<Rectangle>, param4:int = -1, param5:int = 25, param6:int = 1, param7:Boolean = false, param8:Boolean = false, param9:ColorTransform = null)
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         if(_loc10_)
         {
            super(null,param2,param5,param7,param8,param6,param4,param9);
            if(_loc10_)
            {
               this.spritesheet = param1;
               if(!_loc11_)
               {
                  this.tileDimensions = param3;
                  if(_loc10_)
                  {
                     if(param1 == null)
                     {
                        throw new Error("SpriteSheetClip needs a valid spritesheet Object!");
                     }
                     if(!_loc11_)
                     {
                        if(param3.length > 1)
                        {
                           if(_loc10_ || Boolean(param3))
                           {
                           }
                        }
                        else if(param4 != -1)
                        {
                           if(!_loc11_)
                           {
                              addr72:
                              maxFrames = param4;
                              if(_loc11_ && Boolean(param2))
                              {
                              }
                           }
                           addr120:
                           this.init();
                           if(_loc10_)
                           {
                           }
                        }
                        else
                        {
                           §§push(§§findproperty(maxFrames));
                           §§push(param1.width / (param3[0] as Rectangle).width);
                           if(_loc10_)
                           {
                              §§push(§§pop() * (param1.height / (param3[0] as Rectangle).height));
                           }
                           §§pop().maxFrames = §§pop();
                           if(!(_loc11_ && Boolean(this)))
                           {
                              §§goto(addr120);
                           }
                        }
                        §§goto(addr129);
                     }
                     addr66:
                     §§goto(addr120);
                  }
               }
            }
            maxFrames = param3.length;
            if(!_loc11_)
            {
               §§goto(addr66);
            }
            else
            {
               §§goto(addr72);
            }
         }
         §§goto(addr120);
      }
      
      private function init() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(conditionsOk())
            {
               if(_loc1_ || _loc2_)
               {
               }
            }
            §§goto(addr62);
         }
         if(_autoDeleteCache)
         {
            if(_loc1_)
            {
               registerCacheID();
               if(_loc1_ || _loc1_)
               {
               }
            }
            §§goto(addr62);
         }
         this.flattenDisplayObject(this.spritesheet,_cacheID);
         addr62:
      }
      
      public function updateSpriteSheet(param1:BitmapData) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            §§push(this.spritesheet.width == param1.width);
            if(!(_loc2_ && _loc2_))
            {
               §§push(!§§pop());
               if(!(_loc2_ && _loc3_))
               {
                  if(!§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§pop();
                        if(_loc3_ || _loc2_)
                        {
                           §§push(this.spritesheet.height == param1.height);
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     §§push(!§§pop());
                  }
               }
            }
            if(§§pop())
            {
               if(_loc3_)
               {
               }
            }
            this.flattenDisplayObject(param1,_cacheID,true);
            return;
         }
         throw new Error("Spritesheet must have the same width and height as the current Spritesheet");
      }
      
      private function flattenDisplayObject(param1:BitmapData, param2:String = null, param3:Boolean = false) : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc7_:Rectangle = null;
         var _loc8_:BCBitmapData = null;
         var _loc4_:Point = new Point();
         if(!_loc10_)
         {
            §§push(param3);
            if(_loc9_)
            {
               §§push(!§§pop());
               if(_loc10_ && Boolean(param2))
               {
               }
               §§goto(addr40);
            }
            if(§§pop())
            {
               if(!_loc10_)
               {
                  addr40:
                  §§pop();
                  if(_loc9_ || Boolean(this))
                  {
                     addr51:
                     if(param1 is BitmapData)
                     {
                        if(_loc9_)
                        {
                           if(_endFrame != -1)
                           {
                              if(!_loc10_)
                              {
                                 if(_endFrame < _startFrame)
                                 {
                                    if(_loc9_)
                                    {
                                       throw new Error("endframe is smaller than starframe!");
                                    }
                                 }
                              }
                              addr80:
                           }
                           else
                           {
                              frames = maxFrames;
                              if(_loc9_)
                              {
                              }
                           }
                           §§goto(addr93);
                        }
                     }
                  }
                  frames = _endFrame;
                  if(_loc9_ || Boolean(this))
                  {
                     §§goto(addr80);
                  }
                  §§goto(addr93);
               }
            }
            §§goto(addr51);
         }
         bitmapDataPlayList = new Vector.<BCBitmapData>(frames);
         addr93:
         var _loc5_:int = 0;
         var _loc6_:int = _startFrame - 1;
         while(true)
         {
            if(_loc6_ >= frames)
            {
               if(!(_loc10_ && Boolean(this)))
               {
                  addr347:
                  if(!param3)
                  {
                     if(!(_loc10_ && param3))
                     {
                        break;
                     }
                  }
               }
               addr361:
               updateFrame();
            }
            else
            {
               §§push(param3);
               if(!(_loc10_ && param3))
               {
                  §§push(!§§pop());
                  if(_loc9_ || Boolean(this))
                  {
                  }
                  addr141:
                  if(§§pop())
                  {
                     if(_loc10_)
                     {
                        continue;
                     }
                     bitmapDataPlayList[_loc6_] = cache[param2 + "_" + _loc6_];
                     if(_loc10_ && Boolean(param1))
                     {
                        continue;
                     }
                  }
                  else
                  {
                     _loc7_ = null;
                     if(_loc9_ || Boolean(param2))
                     {
                        if(this.tileDimensions.length <= 1)
                        {
                           _loc7_ = this.getRectangle(_loc6_);
                        }
                        addr203:
                        if(!param3)
                        {
                           addr205:
                           _loc8_ = new BCBitmapData(_loc7_.width,_loc7_.height,true,0);
                           if(_loc9_ || Boolean(param2))
                           {
                           }
                           addr279:
                           §§push(param3);
                           if(_loc9_)
                           {
                              §§push(!§§pop());
                              if(_loc9_ || Boolean(param2))
                              {
                                 if(§§pop())
                                 {
                                    if(_loc9_ || Boolean(this))
                                    {
                                       §§pop();
                                       if(_loc9_)
                                       {
                                          addr302:
                                          §§push(param2 == null);
                                          if(_loc9_)
                                          {
                                          }
                                       }
                                       addr311:
                                       §§push(§§findproperty(addBitmapData));
                                       §§push(param2 + "_");
                                       if(_loc9_)
                                       {
                                          §§push(§§pop() + _loc6_);
                                       }
                                       §§pop().addBitmapData(§§pop(),_loc8_);
                                    }
                                 }
                              }
                              §§push(!§§pop());
                           }
                           if(§§pop())
                           {
                              if(!_loc10_)
                              {
                                 §§goto(addr311);
                              }
                           }
                        }
                        else
                        {
                           _loc8_ = cache[this.cacheID + "_" + _loc6_];
                        }
                        _loc8_.copyPixels(param1,_loc7_,_loc4_);
                        if(_loc9_)
                        {
                           if(_colorTransform != null)
                           {
                              if(!(_loc10_ && Boolean(param1)))
                              {
                                 _loc8_.colorTransform(_loc8_.rect,_colorTransform);
                                 if(_loc10_ && param3)
                                 {
                                 }
                              }
                           }
                           §§push(param3);
                           if(!_loc10_)
                           {
                              if(!§§pop())
                              {
                                 if(!(_loc10_ && Boolean(param2)))
                                 {
                                    bitmapDataPlayList[_loc6_] = _loc8_;
                                    if(_loc9_)
                                    {
                                    }
                                 }
                                 §§goto(addr302);
                              }
                           }
                           §§goto(addr279);
                        }
                        §§goto(addr311);
                     }
                     _loc7_ = this.tileDimensions[_loc5_++] as Rectangle;
                     if(!_loc10_)
                     {
                        §§goto(addr203);
                     }
                     §§goto(addr205);
                  }
                  _loc6_++;
                  if(!(_loc9_ || Boolean(this)))
                  {
                     break;
                  }
                  continue;
               }
               if(§§pop())
               {
                  if(!_loc10_)
                  {
                     §§pop();
                     if(_loc9_)
                     {
                        §§push(§§findproperty(search));
                        §§push(param2 + "_");
                        if(_loc9_)
                        {
                           §§push(§§pop() + _loc6_);
                        }
                        §§push(Boolean(§§pop().search(§§pop())));
                        if(_loc10_ && param3)
                        {
                           §§goto(addr347);
                        }
                     }
                  }
               }
               §§goto(addr141);
            }
            §§goto(addr363);
         }
         _frame = _startFrame - 1;
         if(!_loc10_)
         {
            §§goto(addr361);
         }
         addr363:
      }
      
      private function getRectangle(param1:int) : Rectangle
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(param1)))
         {
            if(this.rect == null)
            {
               if(_loc4_ || Boolean(this))
               {
                  this.rect = new Rectangle();
               }
            }
         }
         §§push(param1);
         if(_loc4_ || _loc2_)
         {
            §§push(int(§§pop() * (this.tileDimensions[0] as Rectangle).width));
         }
         var _loc2_:* = §§pop();
         §§push(_loc2_);
         if(_loc4_)
         {
            §§push(int(§§pop() / this.spritesheet.width));
         }
         var _loc3_:* = §§pop();
         if(_loc4_ || Boolean(this))
         {
            this.rect.y = _loc3_ * (this.tileDimensions[0] as Rectangle).height;
            if(_loc5_ && Boolean(param1))
            {
            }
            §§goto(addr146);
         }
         this.rect.x = _loc2_ - _loc3_ * this.spritesheet.width;
         if(_loc4_ || _loc3_)
         {
            this.rect.width = (this.tileDimensions[0] as Rectangle).width;
            if(!(_loc5_ && Boolean(this)))
            {
               this.rect.height = (this.tileDimensions[0] as Rectangle).height;
            }
         }
         addr146:
         return this.rect;
      }
      
      override public function clone() : Object
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SpriteSheetClip = new SpriteSheetClip(this.spritesheet,_cacheID,this.tileDimensions,_endFrame,fps,_startFrame,removeAfterPlay,_autoDeleteCache,_colorTransform);
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.mouseEnabled = this.mouseEnabled;
            if(_loc2_)
            {
            }
            §§goto(addr60);
         }
         _loc1_.mouseChildren = this.mouseChildren;
         addr60:
         return _loc1_;
      }
   }
}

