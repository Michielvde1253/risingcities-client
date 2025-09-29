package as3isolib.core
{
   import as3isolib.bounds.IBounds;
   import as3isolib.bounds.PrimitiveBounds;
   import as3isolib.data.RenderData;
   import as3isolib.events.IsoEvent;
   import as3isolib.geom.IsoMath;
   import as3isolib.geom.Pt;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   
   use namespace as3isolib_internal;
   
   public class IsoDisplayObject extends IsoContainer implements IIsoDisplayObject
   {
      private var cachedRenderData:RenderData;
      
      private var _isAnimated:Boolean = false;
      
      protected var isoBoundsObject:IBounds;
      
      public var usePreciseValues:Boolean = false;
      
      as3isolib_internal var isoX:Number = 0;
      
      protected var oldX:Number;
      
      as3isolib_internal var isoY:Number = 0;
      
      protected var oldY:Number;
      
      as3isolib_internal var isoZ:Number = 0;
      
      protected var oldZ:Number;
      
      private var dist:Number;
      
      as3isolib_internal var isoWidth:Number = 0;
      
      protected var oldWidth:Number;
      
      as3isolib_internal var isoLength:Number = 0;
      
      protected var oldLength:Number;
      
      as3isolib_internal var isoHeight:Number = 0;
      
      protected var oldHeight:Number;
      
      private var bRenderAsOrphan:Boolean = false;
      
      public var autoUpdate:Boolean = false;
      
      as3isolib_internal var bInvalidateEventDispatched:Boolean = false;
      
      as3isolib_internal var bPositionInvalidated:Boolean = false;
      
      as3isolib_internal var bSizeInvalidated:Boolean = false;
      
      public function IsoDisplayObject(param1:Object = null)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(_loc3_)
            {
               if(param1)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     this.createObjectFromDescriptor(param1);
                  }
               }
            }
         }
      }
      
      public function getRenderData() : RenderData
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:* = false;
         var _loc3_:BitmapData = null;
         var _loc4_:RenderData = null;
         var _loc1_:Rectangle = mainContainer.getBounds(mainContainer);
         if(!(_loc5_ && Boolean(this)))
         {
            §§push(this.isInvalidated);
            if(!_loc5_)
            {
               §§push(§§pop());
               if(_loc6_)
               {
                  if(!§§pop())
                  {
                     if(_loc6_ || Boolean(_loc3_))
                     {
                     }
                  }
               }
               §§goto(addr65);
            }
            §§pop();
            if(_loc6_ || _loc2_)
            {
            }
            §§goto(addr76);
         }
         §§push(this.cachedRenderData);
         if(!_loc5_)
         {
            §§push(!§§pop());
            if(!_loc5_)
            {
               addr65:
               if(§§pop())
               {
                  if(_loc6_)
                  {
                     addr73:
                     §§push(this.bRenderAsOrphan);
                     if(_loc6_)
                     {
                        §§push(§§pop());
                     }
                     _loc2_ = §§pop();
                     if(!_loc5_)
                     {
                        addr76:
                        this.bRenderAsOrphan = true;
                        if(_loc6_ || Boolean(this))
                        {
                        }
                        §§goto(addr217);
                     }
                     render(true);
                     if(_loc5_ && _loc2_)
                     {
                        addr209:
                        §§push(this.cachedRenderData);
                     }
                     §§goto(addr217);
                  }
                  _loc3_ = new BitmapData(_loc1_.width + 1,_loc1_.height + 1,true,0);
                  if(_loc6_)
                  {
                     _loc3_.draw(mainContainer,new Matrix(1,0,0,1,-_loc1_.left,-_loc1_.top));
                  }
                  _loc4_ = new RenderData();
                  _loc4_.x = mainContainer.x + _loc1_.left;
                  if(!_loc5_)
                  {
                     _loc4_.y = mainContainer.y + _loc1_.top;
                     if(!(_loc5_ && _loc2_))
                     {
                        _loc4_.bitmapData = _loc3_;
                        if(!(_loc5_ && Boolean(_loc1_)))
                        {
                           this.cachedRenderData = _loc4_;
                           if(_loc6_)
                           {
                           }
                        }
                     }
                     §§goto(addr179);
                  }
                  this.bRenderAsOrphan = _loc2_;
                  addr179:
                  §§goto(addr217);
               }
               else
               {
                  §§push(this.cachedRenderData);
                  if(_loc6_ || Boolean(_loc3_))
                  {
                     addr196:
                     §§pop().x = mainContainer.x + _loc1_.left;
                     if(!(_loc5_ && Boolean(_loc1_)))
                     {
                        §§goto(addr209);
                     }
                     §§goto(addr217);
                  }
               }
               §§pop().y = mainContainer.y + _loc1_.top;
               addr217:
               return this.cachedRenderData;
            }
            §§goto(addr73);
         }
         §§goto(addr196);
      }
      
      public function get isAnimated() : Boolean
      {
         return this._isAnimated;
      }
      
      public function set isAnimated(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._isAnimated = param1;
         }
      }
      
      public function get isoBounds() : IBounds
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.isoBoundsObject);
            if(_loc2_)
            {
               §§push(!§§pop());
               if(!_loc1_)
               {
                  if(!§§pop())
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  addr59:
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§push(this.isoBoundsObject);
               }
               §§pop();
               if(_loc2_ || _loc1_)
               {
                  §§push(this.isInvalidated);
                  if(_loc2_)
                  {
                     §§push(§§pop());
                  }
                  §§goto(addr59);
               }
            }
            return §§pop();
         }
         this.isoBoundsObject = new PrimitiveBounds(this);
         §§goto(addr59);
      }
      
      public function get screenBounds() : Rectangle
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rectangle = mainContainer.getBounds(mainContainer);
         if(_loc2_)
         {
            _loc1_.x += mainContainer.x;
            if(_loc2_)
            {
               _loc1_.y += mainContainer.y;
            }
         }
         return _loc1_;
      }
      
      public function getBounds(param1:DisplayObject) : Rectangle
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:Rectangle = this.screenBounds;
         var _loc3_:Point = new Point(_loc2_.x,_loc2_.y);
         _loc3_ = IIsoContainer(parent).container.localToGlobal(_loc3_);
         _loc3_ = param1.globalToLocal(_loc3_);
         if(!_loc4_)
         {
            _loc2_.x = _loc3_.x;
            if(_loc5_ || Boolean(_loc2_))
            {
            }
            §§goto(addr70);
         }
         _loc2_.y = _loc3_.y;
         addr70:
         return _loc2_;
      }
      
      public function get inverseOriginX() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(IsoMath);
         §§push(§§findproperty(Pt));
         §§push(this.x);
         if(_loc1_ || _loc1_)
         {
            §§goto(addr47);
         }
         §§push(this.y);
         if(_loc1_)
         {
            §§push(this.length);
            if(!_loc2_)
            {
               §§push(§§pop() + §§pop());
            }
            §§goto(addr47);
         }
         addr47:
         §§push(this.width);
         if(!_loc2_)
         {
            §§push(§§pop() + §§pop());
         }
         return §§pop().isoToScreen(new §§pop().Pt(§§pop(),§§pop(),this.z)).x;
      }
      
      public function get inverseOriginY() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(IsoMath);
         §§push(§§findproperty(Pt));
         §§push(this.x);
         if(_loc2_ || _loc1_)
         {
            §§goto(addr53);
         }
         §§push(this.y);
         if(_loc2_ || _loc2_)
         {
            addr53:
            §§push(this.width);
            if(!_loc1_)
            {
               §§push(§§pop() + §§pop());
            }
            §§push(this.length);
            if(!(_loc1_ && _loc2_))
            {
               addr63:
               §§push(§§pop() + §§pop());
               §§push(this.z);
            }
            return §§pop().isoToScreen(new §§pop().Pt(§§pop(),§§pop(),§§pop())).y;
         }
         §§goto(addr63);
      }
      
      public function moveTo(param1:Number, param2:Number, param3:Number) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            this.x = param1;
            if(!_loc4_)
            {
               this.y = param2;
               if(_loc5_)
               {
               }
            }
            this.z = param3;
         }
      }
      
      public function moveBy(param1:Number, param2:Number, param3:Number) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(param2)))
         {
            §§push(this);
            §§push(this.x);
            if(!(_loc5_ && Boolean(param3)))
            {
               §§push(§§pop() + param1);
            }
            §§pop().x = §§pop();
            if(_loc4_ || Boolean(param2))
            {
            }
            §§goto(addr82);
         }
         §§push(this);
         §§push(this.y);
         if(!(_loc5_ && Boolean(param3)))
         {
            §§push(§§pop() + param2);
         }
         §§pop().y = §§pop();
         if(!(_loc5_ && Boolean(param1)))
         {
            §§push(this);
            §§push(this.z);
            if(_loc4_)
            {
               §§push(§§pop() + param3);
            }
            §§pop().z = §§pop();
         }
         addr82:
      }
      
      [Bindable("move")]
      public function get x() : Number
      {
         return this.as3isolib_internal::isoX;
      }
      
      public function set x(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            §§push(this.usePreciseValues);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(Math.round(param1));
                     if(!(_loc3_ && Boolean(this)))
                     {
                        param1 = §§pop();
                        if(_loc3_ && _loc2_)
                        {
                        }
                        §§goto(addr108);
                     }
                     addr60:
                     if(§§pop() != param1)
                     {
                        addr92:
                        if(!(_loc3_ && _loc2_))
                        {
                           this.oldX = this.as3isolib_internal::isoX;
                           if(_loc2_ || Boolean(this))
                           {
                           }
                           addr96:
                           §§push(this.autoUpdate);
                        }
                        this.invalidatePosition();
                        if(!_loc3_)
                        {
                           §§goto(addr96);
                        }
                     }
                     §§goto(addr108);
                  }
                  §§goto(addr106);
               }
               §§goto(addr60);
               §§push(this.as3isolib_internal::isoX);
            }
            if(§§pop())
            {
               if(_loc2_ || Boolean(this))
               {
                  addr106:
                  render();
                  §§goto(addr108);
               }
            }
            addr108:
            return;
         }
         this.as3isolib_internal::isoX = param1;
         if(_loc2_)
         {
            §§goto(addr92);
         }
         §§goto(addr96);
      }
      
      public function get screenX() : Number
      {
         return IsoMath.isoToScreen(new Pt(this.x,this.y,this.z)).x;
      }
      
      [Bindable("move")]
      public function get y() : Number
      {
         return this.as3isolib_internal::isoY;
      }
      
      public function set y(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.usePreciseValues);
            if(_loc2_ || Boolean(param1))
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                     §§push(Math.round(param1));
                     if(_loc2_ || Boolean(this))
                     {
                        param1 = §§pop();
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                     addr55:
                     if(§§pop() != param1)
                     {
                        addr101:
                        if(_loc2_ || _loc3_)
                        {
                           this.oldY = this.as3isolib_internal::isoY;
                           if(_loc2_ || _loc3_)
                           {
                           }
                           addr87:
                           this.invalidatePosition();
                           if(!_loc3_)
                           {
                              §§push(this.autoUpdate);
                           }
                        }
                        render();
                     }
                  }
                  this.as3isolib_internal::isoY = param1;
                  if(_loc2_)
                  {
                     §§goto(addr87);
                  }
                  §§goto(addr101);
               }
               §§goto(addr55);
               §§push(this.as3isolib_internal::isoY);
            }
            if(§§pop())
            {
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr101);
               }
            }
         }
      }
      
      public function get screenY() : Number
      {
         return IsoMath.isoToScreen(new Pt(this.x,this.y,this.z)).y;
      }
      
      [Bindable("move")]
      public function get z() : Number
      {
         return this.as3isolib_internal::isoZ;
      }
      
      public function set z(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(this.usePreciseValues);
            if(_loc2_ || _loc3_)
            {
               if(!§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                     §§push(Math.round(param1));
                     if(!_loc3_)
                     {
                        param1 = §§pop();
                        if(_loc3_ && _loc2_)
                        {
                        }
                        addr97:
                        this.invalidatePosition();
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                     §§goto(addr60);
                  }
                  §§push(this.autoUpdate);
               }
               addr60:
               if(§§pop() != param1)
               {
                  if(_loc2_ || _loc2_)
                  {
                     this.oldZ = this.as3isolib_internal::isoZ;
                     if(!(_loc3_ && _loc2_))
                     {
                        this.as3isolib_internal::isoZ = param1;
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           §§goto(addr97);
                        }
                     }
                  }
               }
               return;
               §§push(this.as3isolib_internal::isoZ);
            }
            if(§§pop())
            {
               if(_loc2_ || Boolean(param1))
               {
               }
            }
            §§goto(addr60);
         }
         render();
         §§goto(addr60);
      }
      
      public function get distance() : Number
      {
         return this.dist;
      }
      
      public function set distance(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.dist = param1;
         }
      }
      
      public function setSize(param1:Number, param2:Number, param3:Number) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(param3))
         {
            this.width = param1;
            if(!_loc4_)
            {
               this.length = param2;
               if(_loc5_)
               {
               }
            }
            this.height = param3;
         }
      }
      
      [Bindable("resize")]
      public function get width() : Number
      {
         return this.as3isolib_internal::isoWidth;
      }
      
      public function set width(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(this.usePreciseValues);
            if(_loc2_ || _loc2_)
            {
               if(!§§pop())
               {
                  if(!_loc3_)
                  {
                     §§push(Math.round(param1));
                     if(!_loc3_)
                     {
                        param1 = §§pop();
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        §§goto(addr122);
                     }
                     addr64:
                     param1 = §§pop();
                     if(!_loc3_)
                     {
                        addr69:
                        if(this.as3isolib_internal::isoWidth != param1)
                        {
                           if(!(_loc3_ && _loc3_))
                           {
                              this.oldWidth = this.as3isolib_internal::isoWidth;
                              if(!_loc3_)
                              {
                                 this.as3isolib_internal::isoWidth = param1;
                                 if(_loc2_ || Boolean(this))
                                 {
                                 }
                                 addr110:
                                 §§push(this.autoUpdate);
                              }
                           }
                        }
                        §§goto(addr122);
                     }
                     this.invalidateSize();
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr110);
                     }
                     §§goto(addr122);
                  }
               }
            }
            if(§§pop())
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  render();
               }
            }
            addr122:
            return;
         }
         §§push(Math.abs(param1));
         if(_loc2_ || _loc2_)
         {
            §§goto(addr64);
         }
         §§goto(addr69);
      }
      
      [Bindable("resize")]
      public function get length() : Number
      {
         return this.as3isolib_internal::isoLength;
      }
      
      public function set length(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this.usePreciseValues);
            if(_loc3_ || _loc3_)
            {
               if(!§§pop())
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(Math.round(param1));
                     if(_loc3_ || _loc3_)
                     {
                        param1 = §§pop();
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                     §§goto(addr118);
                  }
                  this.invalidateSize();
                  if(_loc3_ || Boolean(param1))
                  {
                     §§goto(addr111);
                  }
                  §§goto(addr118);
               }
               §§push(Math.abs(param1));
               if(!_loc2_)
               {
                  param1 = §§pop();
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(this.as3isolib_internal::isoLength);
                  }
               }
               §§goto(addr118);
            }
            if(§§pop())
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr118);
         }
         render();
         addr118:
         if(§§pop() != param1)
         {
            if(_loc3_)
            {
               this.oldLength = this.as3isolib_internal::isoLength;
               if(_loc2_ && _loc2_)
               {
               }
            }
            this.as3isolib_internal::isoLength = param1;
            if(_loc2_)
            {
            }
            addr111:
            §§push(this.autoUpdate);
         }
      }
      
      [Bindable("resize")]
      public function get height() : Number
      {
         return this.as3isolib_internal::isoHeight;
      }
      
      public function set height(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this.usePreciseValues);
            if(_loc3_)
            {
               if(!§§pop())
               {
                  if(_loc3_)
                  {
                     §§push(Math.round(param1));
                     if(!(_loc2_ && _loc2_))
                     {
                        param1 = §§pop();
                        if(_loc3_)
                        {
                        }
                        §§goto(addr75);
                     }
                     addr65:
                     if(§§pop() != param1)
                     {
                        if(!_loc2_)
                        {
                           this.oldHeight = this.as3isolib_internal::isoHeight;
                           if(!_loc2_)
                           {
                              §§goto(addr75);
                           }
                        }
                        §§goto(addr96);
                     }
                     §§goto(addr75);
                  }
               }
               §§push(Math.abs(param1));
               if(!_loc2_)
               {
                  param1 = §§pop();
                  if(_loc3_ || Boolean(param1))
                  {
                     §§push(this.as3isolib_internal::isoHeight);
                  }
                  §§goto(addr75);
               }
               §§goto(addr65);
            }
            if(§§pop())
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr75);
         }
         render();
         addr75:
         this.as3isolib_internal::isoHeight = param1;
         if(!_loc2_)
         {
            this.invalidateSize();
            if(_loc3_ || _loc2_)
            {
               addr96:
               §§push(this.autoUpdate);
            }
         }
      }
      
      public function get renderAsOrphan() : Boolean
      {
         return this.bRenderAsOrphan;
      }
      
      public function set renderAsOrphan(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.bRenderAsOrphan = param1;
         }
      }
      
      override protected function renderLogic(param1:Boolean = true) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(!hasParent);
            if(_loc3_ || param1)
            {
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§pop();
                     if(_loc3_)
                     {
                        §§push(this.renderAsOrphan);
                        if(_loc2_ && Boolean(this))
                        {
                        }
                        addr76:
                        if(§§pop())
                        {
                           if(!(_loc2_ && _loc2_))
                           {
                              this.validatePosition();
                              if(_loc2_ && _loc3_)
                              {
                              }
                              addr129:
                              this.as3isolib_internal::bSizeInvalidated = false;
                              if(!_loc2_)
                              {
                                 addr134:
                                 this.as3isolib_internal::bInvalidateEventDispatched = false;
                                 if(_loc3_ || Boolean(this))
                                 {
                                    addr144:
                                    super.renderLogic(param1);
                                 }
                              }
                           }
                        }
                        addr105:
                        if(this.as3isolib_internal::bSizeInvalidated)
                        {
                           if(_loc3_ || Boolean(this))
                           {
                              this.validateSize();
                              if(_loc3_ || _loc3_)
                              {
                              }
                              §§goto(addr144);
                           }
                           §§goto(addr129);
                        }
                        §§goto(addr134);
                     }
                     return;
                  }
                  §§push(!§§pop());
                  if(_loc2_)
                  {
                  }
                  §§goto(addr105);
               }
            }
            if(§§pop())
            {
               if(!(_loc2_ && _loc2_))
               {
                  return;
               }
            }
            else
            {
               §§push(this.as3isolib_internal::bPositionInvalidated);
               if(_loc2_)
               {
               }
               §§goto(addr76);
            }
            §§goto(addr134);
         }
         this.as3isolib_internal::bPositionInvalidated = false;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr76);
         }
         §§goto(addr129);
      }
      
      protected function validatePosition() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:Pt = new Pt(this.x,this.y,this.z);
         if(!_loc4_)
         {
            IsoMath.isoToScreen(_loc1_);
            if(_loc3_ || Boolean(this))
            {
               mainContainer.x = _loc1_.x;
               if(_loc4_)
               {
               }
            }
            mainContainer.y = _loc1_.y;
         }
         var _loc2_:IsoEvent = new IsoEvent(IsoEvent.MOVE,true);
         if(!_loc4_)
         {
            _loc2_.propName = "position";
            if(_loc3_)
            {
            }
            addr101:
            dispatchEvent(_loc2_);
            §§goto(addr104);
         }
         _loc2_.oldValue = {
            "x":this.oldX,
            "y":this.oldY,
            "z":this.oldZ
         };
         if(!_loc4_)
         {
            _loc2_.newValue = {
               "x":this.as3isolib_internal::isoX,
               "y":this.as3isolib_internal::isoY,
               "z":this.as3isolib_internal::isoZ
            };
            if(_loc4_)
            {
            }
            addr104:
            return;
         }
         §§goto(addr101);
      }
      
      protected function validateSize() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:IsoEvent = new IsoEvent(IsoEvent.RESIZE,true);
         if(_loc3_ || _loc2_)
         {
            _loc1_.propName = "size";
            if(_loc3_)
            {
               _loc1_.oldValue = {
                  "width":this.oldWidth,
                  "length":this.oldLength,
                  "height":this.oldHeight
               };
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.newValue = {
                     "width":this.as3isolib_internal::isoWidth,
                     "length":this.as3isolib_internal::isoLength,
                     "height":this.as3isolib_internal::isoHeight
                  };
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr83);
         }
         dispatchEvent(_loc1_);
         addr83:
      }
      
      public function invalidatePosition() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.as3isolib_internal::bPositionInvalidated = true;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr46);
         }
         if(!this.as3isolib_internal::bInvalidateEventDispatched)
         {
            if(_loc2_)
            {
               dispatchEvent(new IsoEvent(IsoEvent.INVALIDATE));
               if(_loc2_)
               {
                  §§goto(addr46);
               }
            }
         }
         addr46:
         this.as3isolib_internal::bInvalidateEventDispatched = true;
      }
      
      public function invalidateSize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.as3isolib_internal::bSizeInvalidated = true;
            if(!_loc1_)
            {
               if(!this.as3isolib_internal::bInvalidateEventDispatched)
               {
                  if(!(_loc1_ && _loc1_))
                  {
                     dispatchEvent(new IsoEvent(IsoEvent.INVALIDATE));
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            this.as3isolib_internal::bInvalidateEventDispatched = true;
         }
      }
      
      override public function get isInvalidated() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§goto(addr45);
         }
         §§push(this.as3isolib_internal::bSizeInvalidated);
         if(!_loc1_)
         {
            §§goto(addr44);
         }
         addr45:
         §§push(this.as3isolib_internal::bPositionInvalidated);
         if(!_loc1_)
         {
            §§push(§§pop());
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                     §§pop();
                  }
                  addr44:
                  §§push(§§pop());
               }
            }
         }
         return §§pop();
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.createChildren();
            if(!(_loc2_ && _loc1_))
            {
               mainContainer.cacheAsBitmap = this._isAnimated;
            }
         }
      }
      
      public function clone() : *
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:Class = getDefinitionByName(getQualifiedClassName(this)) as Class;
         var _loc2_:IIsoDisplayObject = new _loc1_();
         if(!(_loc4_ && _loc3_))
         {
            _loc2_.setSize(this.as3isolib_internal::isoWidth,this.as3isolib_internal::isoLength,this.as3isolib_internal::isoHeight);
         }
         return _loc2_;
      }
      
      private function createObjectFromDescriptor(param1:Object) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:String = null;
         for(_loc2_ in param1)
         {
            if(!_loc5_)
            {
               if(!this.hasOwnProperty(_loc2_))
               {
                  continue;
               }
               if(_loc5_ && Boolean(_loc2_))
               {
                  continue;
               }
            }
            this[_loc2_] = param1[_loc2_];
         }
      }
   }
}

