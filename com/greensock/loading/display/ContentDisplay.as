package com.greensock.loading.display
{
   import com.greensock.loading.core.LoaderItem;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   
   public class ContentDisplay extends Sprite
   {
      protected static var _transformProps:Object;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || ContentDisplay)
      {
         _transformProps = {
            "x":1,
            "y":1,
            "z":1,
            "rotationX":1,
            "rotationY":1,
            "rotationZ":1,
            "scaleX":1,
            "scaleY":1,
            "rotation":1,
            "alpha":1,
            "visible":true,
            "blendMode":"normal",
            "centerRegistration":false,
            "crop":false,
            "scaleMode":"stretch",
            "hAlign":"center",
            "vAlign":"center"
         };
      }
      
      protected var _scaleMode:String = "stretch";
      
      protected var _fitWidth:Number;
      
      protected var _fitHeight:Number;
      
      protected var _hAlign:String = "center";
      
      public var data:*;
      
      protected var _loader:LoaderItem;
      
      protected var _centerRegistration:Boolean;
      
      protected var _vAlign:String = "center";
      
      protected var _rawContent:DisplayObject;
      
      protected var _cropContainer:Sprite;
      
      public var gcProtect:*;
      
      protected var _bgAlpha:Number = 0;
      
      protected var _bgColor:uint;
      
      protected var _crop:Boolean;
      
      public function ContentDisplay(param1:LoaderItem)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super();
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr39);
         }
         this.loader = param1;
         addr39:
      }
      
      public function get scaleMode() : String
      {
         return _scaleMode;
      }
      
      public function get crop() : Boolean
      {
         return _crop;
      }
      
      public function get loader() : LoaderItem
      {
         return _loader;
      }
      
      public function get fitHeight() : Number
      {
         return _fitHeight;
      }
      
      public function get bgColor() : uint
      {
         return _bgColor;
      }
      
      public function dispose(param1:Boolean = true, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && param2))
         {
            this.rawContent = null;
            if(!(_loc4_ && _loc3_))
            {
               if(this.parent != null)
               {
                  if(_loc3_ || param2)
                  {
                     this.parent.removeChild(this);
                     if(_loc4_ && param2)
                     {
                     }
                     addr100:
                     _loader.dispose(false);
                     addr99:
                     if(_loc3_ || _loc3_)
                     {
                        addr109:
                        _loader = null;
                     }
                     §§goto(addr112);
                  }
               }
            }
            addr77:
            §§push(_loader);
            if(!(_loc4_ && _loc3_))
            {
               §§pop().unload();
               if(_loc3_)
               {
                  §§goto(addr95);
               }
               §§goto(addr99);
            }
            §§goto(addr100);
         }
         this.gcProtect = null;
         if(_loc3_)
         {
            §§push(_loader);
            if(_loc3_)
            {
               if(§§pop() != null)
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr100);
         }
         §§push(param1);
         if(!_loc4_)
         {
            if(§§pop())
            {
               if(_loc3_)
               {
                  §§goto(addr77);
               }
               §§goto(addr100);
            }
            §§goto(addr95);
         }
         addr95:
         if(param2)
         {
            if(_loc4_)
            {
            }
            §§goto(addr109);
         }
         addr112:
      }
      
      public function set scaleMode(param1:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            §§push(param1 == "none");
            if(_loc3_)
            {
               if(§§pop())
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§pop();
                     if(_loc3_ || _loc2_)
                     {
                        §§push(_rawContent == null);
                        if(!_loc4_)
                        {
                           §§push(!§§pop());
                        }
                     }
                  }
               }
            }
            if(§§pop())
            {
               if(!_loc4_)
               {
                  _rawContent.scaleX = _rawContent.scaleY = 1;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr83);
               }
               §§goto(addr81);
            }
         }
         _scaleMode = param1;
         if(_loc3_ || Boolean(this))
         {
            addr81:
            _update();
            §§goto(addr83);
         }
         addr83:
      }
      
      public function set crop(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && param1))
         {
            _crop = param1;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr39);
         }
         _update();
         addr39:
      }
      
      public function set loader(param1:LoaderItem) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:* = null;
         var _loc3_:* = null;
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            _loader = param1;
            if(!_loc6_)
            {
               §§push(_loader);
               if(_loc7_)
               {
                  if(§§pop() == null)
                  {
                     if(!(_loc6_ && Boolean(this)))
                     {
                        return;
                     }
                  }
                  else
                  {
                     §§push(_loader);
                  }
                  §§goto(addr78);
               }
               if(!§§pop().hasOwnProperty("setContentDisplay"))
               {
                  if(_loc7_ || Boolean(param1))
                  {
                     throw new Error("Incompatible loader used for a ContentDisplay");
                  }
               }
            }
         }
         this.name = _loader.name;
         addr78:
         var _loc4_:* = 0;
         var _loc5_:* = _transformProps;
         for(_loc4_ in _loc5_)
         {
            §§push(_loc4_);
            if(!_loc6_)
            {
               _loc3_ = §§pop();
               addr123:
               if(!(_loc6_ && Boolean(this)))
               {
                  §§push(_loc3_);
               }
               §§push(this);
               §§push(_loc3_);
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  §§push(_loc2_);
                  if(_loc7_ || Boolean(this))
                  {
                     §§push("number");
                     if(_loc7_)
                     {
                        if(§§pop() == §§pop())
                        {
                           addr172:
                           if(_loc7_)
                           {
                              §§push(Number(_loader.vars[_loc3_]));
                           }
                           §§pop()[§§pop()] = §§pop();
                           continue;
                        }
                        §§push(_loc2_);
                     }
                     addr156:
                     if(§§pop() != §§pop())
                     {
                        §§push(Boolean(_loader.vars[_loc3_]));
                     }
                     §§goto(addr172);
                  }
                  §§goto(addr156);
                  §§push("string");
               }
               §§goto(addr172);
               §§push(String(_loader.vars[_loc3_]));
            }
            if(!(§§pop() in _loader.vars))
            {
               continue;
            }
            if(_loc6_ && Boolean(_loc2_))
            {
               continue;
            }
            _loc2_ = typeof _transformProps[_loc3_];
            if(_loc6_ && Boolean(this))
            {
               continue;
            }
            §§goto(addr123);
         }
         if(_loc7_)
         {
            _bgColor = uint(_loader.vars.bgColor);
            if(_loc7_ || Boolean(param1))
            {
               §§push(§§findproperty(_bgAlpha));
               if(!(_loc6_ && Boolean(this)))
               {
                  §§push("bgAlpha");
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     addr247:
                     §§push(_loader);
                     if(!(_loc6_ && Boolean(param1)))
                     {
                        §§push(§§pop() in §§pop().vars);
                        if(!(_loc6_ && Boolean(_loc3_)))
                        {
                           if(§§pop())
                           {
                              if(!_loc6_)
                              {
                                 §§push(Number(_loader.vars.bgAlpha));
                                 if(!_loc7_)
                                 {
                                    addr256:
                                 }
                              }
                              addr259:
                              §§pop()._bgAlpha = §§pop();
                              if(_loc6_)
                              {
                              }
                              addr338:
                              §§push(_loader);
                              if(_loc7_)
                              {
                                 if(§§pop().vars.container is DisplayObjectContainer)
                                 {
                                    if(!(_loc6_ && Boolean(_loc2_)))
                                    {
                                       §§push(_loader);
                                       if(_loc7_ || Boolean(_loc2_))
                                       {
                                       }
                                       addr390:
                                       (§§pop() as Object).setContentDisplay(this);
                                       if(_loc6_)
                                       {
                                       }
                                    }
                                    §§goto(addr402);
                                 }
                                 addr369:
                                 §§push(_loader);
                                 if(!_loc6_)
                                 {
                                    if(§§pop().content != this)
                                    {
                                       if(_loc7_ || Boolean(param1))
                                       {
                                          addr389:
                                          §§push(_loader);
                                       }
                                       §§goto(addr402);
                                    }
                                 }
                                 §§goto(addr390);
                              }
                              (§§pop().vars.container as DisplayObjectContainer).addChild(this);
                              if(_loc7_)
                              {
                                 §§goto(addr369);
                              }
                              §§goto(addr389);
                           }
                           else
                           {
                              §§push("bgColor");
                           }
                        }
                        addr249:
                        if(!§§pop())
                        {
                           §§push(0);
                        }
                        §§goto(addr259);
                        §§push(§§pop());
                     }
                     §§goto(addr249);
                     §§push(§§pop() in §§pop().vars);
                  }
                  §§goto(addr247);
                  §§push(_loader);
               }
               §§push(1);
               if(!_loc6_)
               {
                  §§push(§§pop());
                  if(!_loc6_)
                  {
                     §§goto(addr256);
                  }
               }
               else
               {
                  §§goto(addr249);
               }
               §§goto(addr259);
            }
            §§push(§§findproperty(_fitWidth));
            if(_loc7_ || Boolean(param1))
            {
               addr295:
               if(!("fitWidth" in _loader.vars))
               {
                  §§push(Number(_loader.vars.width));
               }
               §§pop()._fitWidth = §§pop();
               if(!_loc6_)
               {
                  §§push(§§findproperty(_fitHeight));
                  if(_loc7_)
                  {
                     addr321:
                     if(!("fitHeight" in _loader.vars))
                     {
                        §§push(Number(_loader.vars.height));
                     }
                     §§pop()._fitHeight = §§pop();
                     if(_loc7_ || Boolean(this))
                     {
                        _update();
                        if(_loc7_ || Boolean(this))
                        {
                           §§goto(addr338);
                        }
                     }
                     §§goto(addr369);
                  }
                  §§push(Number(_loader.vars.fitHeight));
                  if(_loc6_)
                  {
                  }
                  §§goto(addr321);
               }
               §§goto(addr389);
            }
            §§push(Number(_loader.vars.fitWidth));
            if(_loc7_ || Boolean(_loc2_))
            {
            }
            §§goto(addr295);
         }
         this.rawContent = (_loader as Object).rawContent;
         addr402:
      }
      
      public function get centerRegistration() : Boolean
      {
         return _centerRegistration;
      }
      
      public function get vAlign() : String
      {
         return _vAlign;
      }
      
      public function set fitHeight(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            _fitHeight = param1;
            if(_loc3_)
            {
            }
            §§goto(addr23);
         }
         _update();
         addr23:
      }
      
      public function get rawContent() : *
      {
         return _rawContent;
      }
      
      public function set bgAlpha(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            _bgAlpha = param1;
            if(_loc2_)
            {
               _update();
            }
         }
      }
      
      public function get fitWidth() : Number
      {
         return _fitWidth;
      }
      
      public function get bgAlpha() : Number
      {
         return _bgAlpha;
      }
      
      public function set bgColor(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            _bgColor = param1;
            if(_loc2_ && Boolean(param1))
            {
            }
            §§goto(addr40);
         }
         _update();
         addr40:
      }
      
      public function set centerRegistration(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            _centerRegistration = param1;
            if(!(_loc2_ && Boolean(this)))
            {
               _update();
            }
         }
      }
      
      public function set rawContent(param1:*) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || param1)
         {
            §§push(_rawContent == null);
            if(!_loc2_)
            {
               §§push(!§§pop());
               if(_loc3_)
               {
                  §§push(§§pop());
                  if(!(_loc2_ && param1))
                  {
                     if(§§pop())
                     {
                        addr239:
                        if(!(_loc2_ && _loc2_))
                        {
                           §§pop();
                           if(_loc2_ && Boolean(this))
                           {
                           }
                           addr113:
                           §§push(_rawContent.parent == _cropContainer);
                           if(_loc3_ || param1)
                           {
                              addr131:
                              if(§§pop())
                              {
                                 if(!_loc2_)
                                 {
                                    addr134:
                                    _cropContainer.removeChild(_rawContent);
                                    if(_loc3_ || _loc3_)
                                    {
                                       removeChild(_cropContainer);
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          _cropContainer = null;
                                          if(_loc2_)
                                          {
                                          }
                                          addr174:
                                          §§push(_rawContent.parent == null);
                                          if(_loc3_)
                                          {
                                             §§push(§§pop());
                                             if(_loc3_ || _loc2_)
                                             {
                                                addr188:
                                                if(!§§pop())
                                                {
                                                   if(_loc3_)
                                                   {
                                                      addr191:
                                                      §§pop();
                                                      addr255:
                                                      if(_loc3_)
                                                      {
                                                         §§push(_rawContent.parent == this);
                                                         if(_loc3_)
                                                         {
                                                         }
                                                         addr238:
                                                         §§push(!§§pop());
                                                      }
                                                      _update();
                                                   }
                                                }
                                             }
                                             addr204:
                                             if(§§pop())
                                             {
                                                if(_loc3_ || Boolean(this))
                                                {
                                                   addr212:
                                                   §§pop();
                                                   if(_loc3_ || _loc2_)
                                                   {
                                                   }
                                                }
                                             }
                                          }
                                          §§push(!§§pop());
                                          if(_loc2_)
                                          {
                                          }
                                          §§goto(addr238);
                                       }
                                       §§goto(addr257);
                                    }
                                    addr242:
                                    addChildAt(_rawContent as DisplayObject,0);
                                    if(_loc3_ || _loc2_)
                                    {
                                       §§goto(addr255);
                                    }
                                    §§goto(addr257);
                                 }
                                 §§push(_rawContent.parent == _cropContainer);
                                 if(_loc3_ || param1)
                                 {
                                    §§goto(addr238);
                                 }
                              }
                              §§goto(addr159);
                           }
                           §§goto(addr204);
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              §§goto(addr242);
                           }
                        }
                        §§goto(addr255);
                     }
                     addr66:
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           if(_rawContent.parent == this)
                           {
                              if(_loc3_)
                              {
                                 removeChild(_rawContent);
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr134);
                              }
                              §§goto(addr255);
                           }
                           else
                           {
                              §§push(_cropContainer == null);
                              if(_loc3_ || param1)
                              {
                              }
                           }
                           §§goto(addr191);
                        }
                        §§goto(addr166);
                     }
                     addr159:
                     _rawContent = param1 as DisplayObject;
                     if(!_loc2_)
                     {
                        addr166:
                        if(_rawContent == null)
                        {
                           if(!_loc2_)
                           {
                              return;
                           }
                        }
                        else
                        {
                           §§goto(addr174);
                        }
                     }
                     §§goto(addr257);
                  }
                  addr102:
                  if(§§pop())
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr212);
                  }
                  §§goto(addr131);
               }
               addr91:
               §§push(!§§pop());
               if(_loc3_)
               {
                  §§push(§§pop());
                  if(!(_loc2_ && param1))
                  {
                     §§goto(addr102);
                  }
                  §§goto(addr188);
               }
               §§goto(addr239);
            }
            §§pop();
            if(_loc3_)
            {
               §§goto(addr113);
            }
            addr257:
            return;
         }
         §§push(_rawContent == param1);
         if(!_loc2_)
         {
            §§push(!§§pop());
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr66);
            }
            §§goto(addr91);
         }
         §§goto(addr131);
      }
      
      public function set vAlign(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            _vAlign = param1;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr39);
         }
         _update();
         addr39:
      }
      
      protected function _update() : void
      {
         /*
          * Decompilatie fout
          * Timeout (1 minuut) werd bereikt
          * Aantal instructies: 1325
          */
         throw new flash.errors.IllegalOperationError("Niet gedecompileerd vanwege timeout");
      }
      
      public function set fitWidth(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            _fitWidth = param1;
            if(_loc2_)
            {
            }
            §§goto(addr27);
         }
         _update();
         addr27:
      }
      
      public function set hAlign(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            _hAlign = param1;
            if(_loc2_)
            {
            }
            §§goto(addr28);
         }
         _update();
         addr28:
      }
      
      public function get hAlign() : String
      {
         return _hAlign;
      }
   }
}

