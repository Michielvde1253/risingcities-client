package as3isolib.display
{
   import as3isolib.core.IIsoDisplayObject;
   import as3isolib.display.renderers.IViewRenderer;
   import as3isolib.display.scene.IIsoScene;
   import as3isolib.events.IsoEvent;
   import as3isolib.geom.IsoMath;
   import as3isolib.geom.Pt;
   import flash.display.DisplayObject;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import mx.core.IFactory;
   
   public class IsoView extends Sprite implements IIsoView
   {
      public var usePreciseValues:Boolean = false;
      
      protected var targetScreenPt:Pt;
      
      protected var currentScreenPt:Pt;
      
      private var bPositionInvalidated:Boolean = false;
      
      public var autoUpdate:Boolean = false;
      
      private var viewRendererFactories:Array;
      
      protected var scenesArray:Array;
      
      private var _w:Number;
      
      private var _h:Number;
      
      private var _clipContent:Boolean = true;
      
      protected var romTarget:DisplayObject;
      
      protected var romBoundsRect:Rectangle;
      
      public var limitRangeOfMotion:Boolean = true;
      
      private var zoomContainer:Sprite;
      
      protected var mContainer:Sprite;
      
      private var bgContainer:Sprite;
      
      private var fgContainer:Sprite;
      
      private var sceneContainer:Sprite;
      
      private var maskShape:Shape;
      
      private var borderShape:Shape;
      
      private var _showBorder:Boolean = true;
      
      public function IsoView()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this.targetScreenPt = new Pt();
            if(!(_loc2_ && _loc2_))
            {
               this.currentScreenPt = new Pt();
               if(_loc2_ && _loc1_)
               {
               }
               addr108:
               this.zoomContainer.addChild(this.mContainer);
               if(_loc1_)
               {
                  addr115:
                  addChild(this.zoomContainer);
                  if(!(_loc2_ && _loc1_))
                  {
                     addr126:
                     this.maskShape = new Shape();
                     if(_loc1_)
                     {
                        addChild(this.maskShape);
                        if(_loc2_)
                        {
                        }
                     }
                     addr151:
                     addChild(this.borderShape);
                     if(_loc2_ && _loc1_)
                     {
                     }
                  }
                  this.setSize(400,250);
               }
               this.borderShape = new Shape();
               if(_loc1_)
               {
                  §§goto(addr151);
               }
            }
            return;
         }
         this.viewRendererFactories = [];
         if(!(_loc2_ && Boolean(this)))
         {
            this.scenesArray = [];
            if(!(_loc2_ && Boolean(this)))
            {
               super();
               if(_loc1_)
               {
               }
               addr97:
               this.zoomContainer = new Sprite();
               if(_loc1_ || _loc2_)
               {
               }
               §§goto(addr108);
            }
            this.sceneContainer = new Sprite();
            if(!(_loc2_ && _loc1_))
            {
               this.mContainer = new Sprite();
               if(_loc1_)
               {
                  this.mContainer.addChild(this.sceneContainer);
                  if(!_loc2_)
                  {
                     §§goto(addr97);
                  }
               }
               §§goto(addr108);
            }
            §§goto(addr115);
         }
         §§goto(addr126);
      }
      
      [Bindable("as3isolib_move")]
      public function get currentPt() : Pt
      {
         return this.currentScreenPt.clone() as Pt;
      }
      
      public function get currentX() : Number
      {
         return this.currentScreenPt.x;
      }
      
      public function set currentX(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this.currentScreenPt.x != param1)
            {
               if(_loc2_)
               {
                  §§push(this.targetScreenPt);
                  if(_loc2_ || _loc3_)
                  {
                     if(!§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     addr50:
                     §§push(this.targetScreenPt);
                     if(!_loc3_)
                     {
                        addr75:
                        if(!this.usePreciseValues)
                        {
                           §§push(Math.round(param1));
                        }
                        §§pop().x = §§pop();
                        if(!_loc3_)
                        {
                           this.bPositionInvalidated = true;
                           if(_loc2_)
                           {
                              if(this.autoUpdate)
                              {
                                 if(_loc3_ && Boolean(param1))
                                 {
                                 }
                              }
                           }
                        }
                     }
                  }
                  §§push(param1);
                  if(!_loc3_)
                  {
                     §§push(§§pop());
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr75);
               }
               this.targetScreenPt = this.currentScreenPt.clone() as Pt;
               if(_loc2_)
               {
                  §§goto(addr50);
               }
            }
            §§goto(addr95);
         }
         this.render();
         addr95:
      }
      
      public function get currentY() : Number
      {
         return this.currentScreenPt.y;
      }
      
      public function set currentY(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this.currentScreenPt.y != param1)
            {
               if(_loc3_)
               {
               }
               addr94:
               this.render();
            }
            §§goto(addr96);
         }
         §§push(this.targetScreenPt);
         if(!(_loc2_ && _loc3_))
         {
            if(!§§pop())
            {
               if(!_loc2_)
               {
                  this.targetScreenPt = this.currentScreenPt.clone() as Pt;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr96);
               }
            }
            §§push(this.targetScreenPt);
            if(_loc3_)
            {
               addr81:
               if(!this.usePreciseValues)
               {
                  §§push(Math.round(param1));
               }
               §§pop().y = §§pop();
               if(!_loc2_)
               {
                  this.bPositionInvalidated = true;
                  if(_loc3_)
                  {
                     if(this.autoUpdate)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr96:
                  return;
               }
               §§goto(addr94);
            }
         }
         §§push(param1);
         if(!(_loc2_ && Boolean(param1)))
         {
            §§push(§§pop());
            if(_loc2_)
            {
            }
         }
         §§goto(addr81);
      }
      
      public function localToIso(param1:Point) : Pt
      {
         param1 = localToGlobal(param1);
         param1 = this.mainContainer.globalToLocal(param1);
         return IsoMath.screenToIso(new Pt(param1.x,param1.y,0));
      }
      
      public function isoToLocal(param1:Pt) : Point
      {
         param1 = IsoMath.isoToScreen(param1);
         var _loc2_:Point = new Point(param1.x,param1.y);
         _loc2_ = this.mainContainer.localToGlobal(_loc2_);
         return globalToLocal(_loc2_);
      }
      
      public function get isInvalidated() : Boolean
      {
         return this.bPositionInvalidated;
      }
      
      public function invalidatePosition() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this.bPositionInvalidated = true;
         }
      }
      
      public function getInvalidatedScenes() : Array
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:IIsoScene = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this.scenesArray)
         {
            if(_loc5_)
            {
               if(_loc2_.isInvalidated)
               {
                  if(_loc5_)
                  {
                     _loc1_.push(_loc2_);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      public function render(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.preRenderLogic();
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr43);
         }
         this.renderLogic(param1);
         if(!_loc3_)
         {
            this.postRenderLogic();
         }
         addr43:
      }
      
      protected function preRenderLogic() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            dispatchEvent(new IsoEvent(IsoEvent.RENDER));
         }
      }
      
      protected function renderLogic(param1:Boolean = false) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc2_:IIsoScene = null;
         var _loc3_:IViewRenderer = null;
         var _loc4_:IFactory = null;
         if(_loc8_)
         {
            §§push(this.bPositionInvalidated);
            if(!(_loc7_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc7_)
                  {
                  }
                  addr46:
                  this.bPositionInvalidated = false;
                  if(_loc8_ || Boolean(_loc2_))
                  {
                  }
                  addr58:
                  var _loc5_:int = 0;
                  var _loc6_:* = this.scenesArray;
                  loop0:
                  while(true)
                  {
                     §§push(§§hasnext(_loc6_,_loc5_));
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        if(!§§pop())
                        {
                           if(_loc8_)
                           {
                              if(!(_loc7_ && Boolean(_loc3_)))
                              {
                                 if(!_loc7_)
                                 {
                                    addr110:
                                    §§push(Boolean(this.viewRenderers));
                                    if(!(_loc7_ && param1))
                                    {
                                       if(§§pop())
                                       {
                                          if(!(_loc7_ && Boolean(this)))
                                          {
                                             §§pop();
                                             if(!(_loc7_ && Boolean(_loc2_)))
                                             {
                                                §§push(this.numScenes > 0);
                                             }
                                          }
                                       }
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc8_ || Boolean(_loc3_))
                                       {
                                       }
                                    }
                                    §§goto(addr189);
                                 }
                                 _loc5_ = 0;
                                 if(_loc8_)
                                 {
                                 }
                                 §§goto(addr188);
                              }
                              _loc6_ = this.viewRendererFactories;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc6_,_loc5_));
                                 break loop0;
                              }
                           }
                           addr188:
                           addr189:
                        }
                        _loc2_ = §§nextvalue(_loc5_,_loc6_);
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           _loc2_.render(param1);
                        }
                        continue;
                        return;
                     }
                     break;
                  }
                  while(true)
                  {
                     if(§§pop())
                     {
                        _loc4_ = §§nextvalue(_loc5_,_loc6_);
                        _loc3_ = _loc4_.newInstance();
                        if(_loc8_ || Boolean(_loc2_))
                        {
                           _loc3_.renderView(this);
                        }
                        continue;
                     }
                     §§goto(addr187);
                  }
               }
               §§push(param1);
            }
            if(§§pop())
            {
               §§goto(addr58);
            }
            §§goto(addr110);
         }
         this.validatePosition();
         if(_loc8_ || param1)
         {
         }
         §§goto(addr46);
      }
      
      protected function postRenderLogic() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            dispatchEvent(new IsoEvent(IsoEvent.RENDER_COMPLETE));
         }
      }
      
      protected function validatePosition() : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc4_:* = NaN;
         var _loc5_:* = NaN;
         var _loc6_:Rectangle = null;
         var _loc7_:* = false;
         §§push(this.currentScreenPt.x - this.targetScreenPt.x);
         if(_loc8_)
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         §§push(this.currentScreenPt.y - this.targetScreenPt.y);
         if(_loc8_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(_loc8_)
         {
            §§push(this.limitRangeOfMotion);
            if(_loc8_)
            {
               §§push(§§pop());
               if(_loc8_ || _loc2_)
               {
               }
               addr78:
               if(§§pop())
               {
                  if(_loc8_)
                  {
                     §§push(0);
                     if(_loc8_ || _loc3_)
                     {
                        §§push(§§pop());
                        if(_loc8_)
                        {
                           _loc4_ = §§pop();
                           if(_loc8_ || _loc2_)
                           {
                           }
                           addr110:
                           _loc6_ = this.romTarget.getBounds(this);
                           if(!(_loc9_ && _loc1_))
                           {
                              §§push(!this.romBoundsRect.containsRect(_loc6_));
                              if(_loc8_)
                              {
                                 _loc7_ = §§pop();
                                 §§push(_loc7_);
                              }
                              if(§§pop())
                              {
                                 if(_loc8_ || _loc1_)
                                 {
                                    §§push(_loc1_);
                                    if(_loc8_)
                                    {
                                       §§push(0);
                                       if(_loc8_ || _loc1_)
                                       {
                                          if(§§pop() > §§pop())
                                          {
                                             if(!_loc9_)
                                             {
                                                §§push(Math.min(_loc1_,Math.abs(_loc6_.left)));
                                                if(!_loc9_)
                                                {
                                                   _loc4_ = §§pop();
                                                   addr312:
                                                   if(!(_loc9_ && _loc2_))
                                                   {
                                                      addr220:
                                                      §§push(_loc2_);
                                                      if(_loc8_)
                                                      {
                                                         §§push(0);
                                                      }
                                                   }
                                                   this.targetScreenPt.y = this.targetScreenPt.y + _loc2_ - _loc5_;
                                                   if(_loc8_)
                                                   {
                                                      addr324:
                                                      §§push(_loc4_);
                                                      if(_loc8_)
                                                      {
                                                      }
                                                      addr337:
                                                      _loc2_ = §§pop();
                                                   }
                                                }
                                                §§push(§§pop());
                                                if(_loc8_)
                                                {
                                                   addr330:
                                                   _loc1_ = §§pop();
                                                   if(_loc8_)
                                                   {
                                                   }
                                                }
                                                §§goto(addr337);
                                             }
                                             addr333:
                                             §§push(_loc5_);
                                             if(_loc8_)
                                             {
                                             }
                                             §§goto(addr337);
                                          }
                                          else
                                          {
                                             §§push(-1);
                                             if(_loc8_ || _loc1_)
                                             {
                                                §§push(§§pop() * Math.min(Math.abs(_loc1_),Math.abs(_loc6_.right - this.romBoundsRect.right)));
                                                if(!(_loc9_ && _loc1_))
                                                {
                                                   §§push(§§pop());
                                                   if(_loc8_)
                                                   {
                                                      _loc4_ = §§pop();
                                                      if(_loc8_ || _loc1_)
                                                      {
                                                         §§goto(addr220);
                                                      }
                                                      §§goto(addr324);
                                                   }
                                                   §§goto(addr330);
                                                }
                                             }
                                          }
                                          addr257:
                                          §§push(§§pop() * Math.min(Math.abs(_loc2_),Math.abs(_loc6_.bottom - this.romBoundsRect.bottom)));
                                          if(!_loc9_)
                                          {
                                             §§push(§§pop());
                                             if(!_loc9_)
                                             {
                                                _loc5_ = §§pop();
                                                if(_loc8_ || _loc1_)
                                                {
                                                }
                                                §§goto(addr333);
                                             }
                                             §§goto(addr324);
                                          }
                                       }
                                       if(§§pop() > §§pop())
                                       {
                                          if(!(_loc9_ && Boolean(this)))
                                          {
                                             §§push(Math.min(_loc2_,Math.abs(_loc6_.top)));
                                             if(_loc8_ || _loc2_)
                                             {
                                                _loc5_ = §§pop();
                                                if(_loc8_ || Boolean(this))
                                                {
                                                }
                                                §§goto(addr312);
                                             }
                                             §§goto(addr330);
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr257);
                                          §§push(-1);
                                       }
                                    }
                                    §§goto(addr324);
                                    §§push(§§pop());
                                 }
                              }
                              §§push(this.targetScreenPt);
                              if(_loc8_)
                              {
                                 §§push(this.targetScreenPt);
                                 if(_loc8_)
                                 {
                                    §§push(§§pop().x + _loc1_ - _loc4_);
                                    if(_loc8_ || _loc3_)
                                    {
                                       §§pop().x = §§pop();
                                       if(!(_loc9_ && _loc1_))
                                       {
                                          §§goto(addr312);
                                       }
                                    }
                                 }
                              }
                              §§goto(addr312);
                           }
                        }
                        addr102:
                        _loc5_ = §§pop();
                        if(!(_loc9_ && _loc2_))
                        {
                           §§goto(addr110);
                        }
                     }
                     addr101:
                     §§goto(addr102);
                     §§push(§§pop());
                  }
                  §§goto(addr101);
                  §§push(0);
               }
               this.mContainer.x += _loc1_;
               if(!_loc9_)
               {
                  addr348:
                  this.mContainer.y += _loc2_;
               }
            }
            if(§§pop())
            {
               if(_loc8_ || _loc1_)
               {
                  §§pop();
                  if(_loc8_ || _loc3_)
                  {
                     §§push(Boolean(this.romTarget));
                  }
                  §§goto(addr348);
               }
            }
            §§goto(addr78);
         }
         var _loc3_:IsoEvent = new IsoEvent(IsoEvent.MOVE);
         if(_loc8_ || Boolean(_loc3_))
         {
            _loc3_.propName = "currentPt";
            if(_loc8_ || Boolean(_loc3_))
            {
               _loc3_.oldValue = this.currentScreenPt;
               if(!_loc9_)
               {
                  this.currentScreenPt = this.targetScreenPt.clone() as Pt;
                  if(_loc8_)
                  {
                  }
               }
            }
            §§goto(addr410);
         }
         _loc3_.newValue = this.currentScreenPt;
         if(_loc8_)
         {
            dispatchEvent(_loc3_);
         }
         addr410:
      }
      
      public function centerOnPt(param1:Pt, param2:Boolean = true) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:Pt = Pt(param1.clone());
         if(!_loc4_)
         {
            §§push(param2);
            if(!_loc4_)
            {
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     IsoMath.isoToScreen(_loc3_);
                     if(_loc5_)
                     {
                     }
                     §§goto(addr103);
                  }
                  addr81:
                  this.targetScreenPt = _loc3_;
                  if(_loc4_ && Boolean(_loc3_))
                  {
                  }
                  §§goto(addr101);
               }
               §§push(this.usePreciseValues);
            }
            if(!§§pop())
            {
               if(!(_loc4_ && Boolean(_loc3_)))
               {
                  _loc3_.x = Math.round(_loc3_.x);
                  if(_loc5_)
                  {
                     _loc3_.y = Math.round(_loc3_.y);
                     if(_loc5_)
                     {
                        _loc3_.z = Math.round(_loc3_.z);
                        if(_loc4_)
                        {
                        }
                        addr101:
                        this.render();
                        §§goto(addr103);
                     }
                  }
               }
            }
            §§goto(addr81);
         }
         this.bPositionInvalidated = true;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§goto(addr81);
         }
         addr103:
      }
      
      public function centerOnIso(param1:IIsoDisplayObject) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.centerOnPt(param1.isoBounds.centerPt);
         }
      }
      
      public function pan(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.panBy(param1,param2);
         }
      }
      
      public function panBy(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param2))
         {
            this.targetScreenPt = this.currentScreenPt.clone() as Pt;
            if(_loc4_ || Boolean(param2))
            {
               §§push(this.targetScreenPt);
               if(_loc4_ || Boolean(this))
               {
                  §§push(this.targetScreenPt);
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§pop().x = §§pop().x + param1;
                     §§goto(addr95);
                  }
                  §§goto(addr77);
               }
               addr77:
               §§pop().y = §§pop().y + param2;
               if(_loc4_)
               {
               }
               addr95:
               if(!_loc3_)
               {
                  §§push(this.targetScreenPt);
               }
               this.render();
               return;
               §§push(this.targetScreenPt);
            }
         }
         this.bPositionInvalidated = true;
         if(_loc4_ || Boolean(param2))
         {
         }
         §§goto(addr95);
      }
      
      public function panTo(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            this.targetScreenPt = new Pt(param1,param2);
            if(!_loc4_)
            {
               this.bPositionInvalidated = true;
               if(_loc3_)
               {
                  this.render();
               }
            }
         }
      }
      
      public function get currentZoom() : Number
      {
         return this.zoomContainer.scaleX;
      }
      
      public function set currentZoom(param1:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            this.zoomContainer.scaleX = this.zoomContainer.scaleY = param1;
         }
      }
      
      public function zoom(param1:Number) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            this.zoomContainer.scaleX = this.zoomContainer.scaleY = param1;
         }
      }
      
      public function reset() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            var _loc1_:int;
            this.zoomContainer.scaleY = _loc1_ = 1;
            this.zoomContainer.scaleX = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               this.setSize(this._w,this._h);
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr72);
            }
            §§goto(addr66);
         }
         this.mContainer.x = 0;
         if(_loc2_)
         {
            addr66:
            this.mContainer.y = 0;
            if(_loc2_)
            {
            }
            §§goto(addr72);
         }
         addr72:
         this.currentScreenPt = new Pt();
      }
      
      public function get viewRenderers() : Array
      {
         return this.viewRendererFactories;
      }
      
      public function set viewRenderers(param1:Array) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:Array = null;
         var _loc3_:Object = null;
         if(_loc7_ || Boolean(_loc3_))
         {
            if(!param1)
            {
               this.viewRendererFactories = [];
            }
            §§goto(addr111);
         }
         _loc2_ = [];
         for each(_loc3_ in param1)
         {
            if(!_loc6_)
            {
               if(_loc3_ is IFactory)
               {
                  if(_loc7_ || Boolean(_loc3_))
                  {
                     _loc2_.push(_loc3_);
                  }
               }
            }
         }
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            this.viewRendererFactories = _loc2_;
            if(!_loc6_)
            {
               this.bPositionInvalidated = true;
               if(_loc6_)
               {
               }
            }
            if(this.autoUpdate)
            {
               if(_loc6_ && Boolean(this))
               {
               }
            }
            §§goto(addr107);
         }
         this.render();
         addr107:
         addr111:
      }
      
      public function get scenes() : Array
      {
         return this.scenesArray;
      }
      
      public function get numScenes() : uint
      {
         return this.scenesArray.length;
      }
      
      public function addScene(param1:IIsoScene) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.addSceneAt(param1,this.scenesArray.length);
         }
      }
      
      public function addSceneAt(param1:IIsoScene, param2:int) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.containsScene(param1))
            {
               throw new Error("IsoView instance already contains parameter scene");
            }
            if(_loc3_ && Boolean(this))
            {
            }
            addr77:
            return;
            addr72:
         }
         this.scenesArray.splice(param2,0,param1);
         if(!_loc3_)
         {
            param1.hostContainer = null;
            if(_loc4_)
            {
            }
            §§goto(addr72);
         }
         this.sceneContainer.addChildAt(param1.container,param2);
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr72);
         }
         §§goto(addr77);
      }
      
      public function containsScene(param1:IIsoScene) : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:IIsoScene = null;
         for each(_loc2_ in this.scenesArray)
         {
            if(!_loc5_)
            {
               if(param1 == _loc2_)
               {
                  if(!_loc5_)
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
      
      public function getSceneByID(param1:String) : IIsoScene
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:IIsoScene = null;
         var _loc3_:int = 0;
         var _loc4_:* = this.scenesArray;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(_loc5_)
               {
                  break;
               }
               if(_loc2_.id == param1)
               {
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     break;
                  }
               }
            }
            return null;
         }
         return _loc2_;
      }
      
      public function removeScene(param1:IIsoScene) : IIsoScene
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:int = 0;
         if(!_loc4_)
         {
            if(this.containsScene(param1))
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§push(this.scenesArray);
                  if(!_loc4_)
                  {
                     _loc2_ = int(§§pop().indexOf(param1));
                     if(!_loc4_)
                     {
                        §§push(this.scenesArray);
                     }
                  }
                  §§pop().splice(_loc2_,1);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     this.sceneContainer.removeChild(param1.container);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        return param1;
                     }
                  }
               }
            }
         }
         return null;
      }
      
      public function removeAllScenes() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:IIsoScene = null;
         var _loc3_:* = this.scenesArray;
         for each(_loc1_ in _loc3_)
         {
            if(!(_loc4_ && Boolean(_loc1_)))
            {
               if(!this.sceneContainer.contains(_loc1_.container))
               {
                  continue;
               }
               if(!_loc5_)
               {
                  continue;
               }
            }
            this.sceneContainer.removeChild(_loc1_.container);
            if(!(_loc4_ && _loc3_))
            {
               _loc1_.hostContainer = null;
            }
         }
         if(_loc5_)
         {
            this.scenesArray = [];
         }
      }
      
      override public function get width() : Number
      {
         return this._w;
      }
      
      override public function get height() : Number
      {
         return this._h;
      }
      
      public function get size() : Point
      {
         return new Point(this._w,this._h);
      }
      
      public function setSize(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            this._w = Math.round(param1);
            if(!(_loc3_ && Boolean(param2)))
            {
               this._h = Math.round(param2);
               §§goto(addr113);
            }
            §§goto(addr104);
         }
         this.zoomContainer.x = this._w / 2;
         if(!_loc3_)
         {
            addr104:
            this.zoomContainer.y = this._h / 2;
            if(_loc3_)
            {
            }
            §§goto(addr113);
         }
         addr113:
         if(_loc4_ || Boolean(param2))
         {
            this.romBoundsRect = new Rectangle(0,0,this._w + 1,this._h + 1);
            if(_loc4_)
            {
               §§push(this);
               if(_loc4_)
               {
                  addr80:
                  if(!this._clipContent)
                  {
                     §§push(null);
                  }
                  §§pop().scrollRect = §§pop();
                  if(_loc4_ || Boolean(param2))
                  {
                  }
               }
               §§goto(addr80);
               §§push(this.romBoundsRect);
            }
         }
         this.drawBorder();
      }
      
      public function get clipContent() : Boolean
      {
         return this._clipContent;
      }
      
      public function set clipContent(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this._clipContent != param1)
            {
               if(_loc2_ || Boolean(this))
               {
                  this._clipContent = param1;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr40);
         }
         this.reset();
         addr40:
      }
      
      public function get rangeOfMotionTarget() : DisplayObject
      {
         return this.romTarget;
      }
      
      public function set rangeOfMotionTarget(param1:DisplayObject) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.romTarget = param1;
            if(_loc3_ || _loc2_)
            {
               §§push(this);
               if(_loc3_ || _loc2_)
               {
                  addr49:
                  if(!this.romTarget)
                  {
                     §§push(false);
                  }
                  §§pop().limitRangeOfMotion = §§pop();
               }
               §§push(true);
               if(_loc2_)
               {
               }
               §§goto(addr49);
            }
         }
      }
      
      public function get mainContainer() : Sprite
      {
         return this.mContainer;
      }
      
      public function get backgroundContainer() : Sprite
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            if(!this.bgContainer)
            {
               if(_loc2_)
               {
               }
               addr44:
               this.mContainer.addChildAt(this.bgContainer,0);
            }
            §§goto(addr50);
         }
         this.bgContainer = new Sprite();
         if(_loc2_ || _loc2_)
         {
            §§goto(addr44);
         }
         addr50:
         return this.bgContainer;
      }
      
      public function get foregroundContainer() : Sprite
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(!this.fgContainer)
            {
               if(_loc2_)
               {
               }
               addr34:
               this.mContainer.addChild(this.fgContainer);
            }
            §§goto(addr39);
         }
         this.fgContainer = new Sprite();
         if(_loc2_)
         {
            §§goto(addr34);
         }
         addr39:
         return this.fgContainer;
      }
      
      [Bindable("showBorderChanged")]
      public function get showBorder() : Boolean
      {
         return this._showBorder;
      }
      
      public function set showBorder(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && param1))
         {
            if(this._showBorder != param1)
            {
               if(_loc2_)
               {
                  this._showBorder = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     this.drawBorder();
                  }
               }
            }
         }
      }
      
      protected function drawBorder() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Graphics = this.borderShape.graphics;
         if(!_loc3_)
         {
            _loc1_.clear();
            if(!_loc3_)
            {
               if(this.showBorder)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr49);
            }
            §§goto(addr41);
         }
         _loc1_.lineStyle(0);
         if(!_loc3_)
         {
            addr41:
            _loc1_.drawRect(0,0,this._w,this._h);
            §§goto(addr49);
         }
         addr49:
      }
   }
}

