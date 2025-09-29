package as3isolib.display.primitive
{
   import as3isolib.core.IsoDisplayObject;
   import as3isolib.core.as3isolib_internal;
   import as3isolib.events.IsoEvent;
   import as3isolib.graphics.IFill;
   import as3isolib.graphics.IStroke;
   import as3isolib.graphics.SolidColorFill;
   import as3isolib.graphics.Stroke;
   
   use namespace as3isolib_internal;
   
   public class IsoPrimitive extends IsoDisplayObject implements IIsoPrimitive
   {
      public static const DEFAULT_WIDTH:Number = 25;
      
      public static const DEFAULT_HEIGHT:Number = 25;
      
      protected static const DEFAULT_FILL:IFill;
      
      protected static const DEFAULT_STROKE:IStroke;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         DEFAULT_WIDTH = 25;
         if(_loc1_ && _loc2_)
         {
         }
         DEFAULT_HEIGHT = 25;
         §§goto(addr48);
      }
      
      public static const DEFAULT_LENGTH:Number = 25;
      
      if(!(_loc1_ && IsoPrimitive))
      {
         addr48:
         if(!_loc1_)
         {
            DEFAULT_FILL = new SolidColorFill(16777215,1);
            if(_loc1_ && _loc2_)
            {
            }
            §§goto(addr79);
         }
         DEFAULT_STROKE = new Stroke(0,0);
         §§goto(addr79);
      }
      addr79:
      
      private var renderStyle:String = "solid";
      
      private var pStroke:IStroke;
      
      private var fillsArray:Vector.<IFill>;
      
      private var edgesArray:Vector.<IStroke>;
      
      as3isolib_internal var bSytlesInvalidated:Boolean = false;
      
      public function IsoPrimitive(param1:Object = null)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.fillsArray = new Vector.<IFill>();
            if(_loc3_)
            {
               this.edgesArray = new Vector.<IStroke>();
               if(!(_loc2_ && Boolean(param1)))
               {
                  super(param1);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(!param1)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  width = DEFAULT_WIDTH;
                  if(_loc3_)
                  {
                     length = DEFAULT_LENGTH;
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr83);
         }
         height = DEFAULT_HEIGHT;
         addr83:
      }
      
      public function get styleType() : String
      {
         return this.renderStyle;
      }
      
      public function set styleType(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this.renderStyle != param1)
            {
               if(!(_loc2_ && _loc2_))
               {
                  this.renderStyle = param1;
                  if(_loc3_)
                  {
                     this.invalidateStyles();
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  if(autoUpdate)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr61);
         }
         render();
         addr61:
      }
      
      public function get profileStroke() : IStroke
      {
         return this.pStroke;
      }
      
      public function set profileStroke(param1:IStroke) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this.pStroke != param1)
            {
               if(_loc2_)
               {
                  this.pStroke = param1;
                  if(!(_loc3_ && _loc2_))
                  {
                     this.invalidateStyles();
                     if(_loc2_)
                     {
                     }
                     addr51:
                     render();
                  }
               }
            }
            §§goto(addr53);
         }
         if(autoUpdate)
         {
            if(_loc2_ || Boolean(param1))
            {
               §§goto(addr51);
            }
         }
         addr53:
      }
      
      public function get fill() : IFill
      {
         return IFill(this.fills[0]);
      }
      
      public function set fill(param1:IFill) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.fills = [param1,param1,param1,param1,param1,param1];
         }
      }
      
      public function get fills() : Array
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:IFill = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this.fillsArray)
         {
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function set fills(param1:Array) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1)
            {
               if(_loc2_ || Boolean(this))
               {
                  this.fillsArray = Vector.<IFill>(param1);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr71);
               }
               §§goto(addr62);
            }
            else
            {
               this.fillsArray = new Vector.<IFill>();
               if(!(_loc3_ && Boolean(this)))
               {
                  addr62:
                  this.invalidateStyles();
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr71);
               }
            }
         }
         render();
         addr71:
         if(autoUpdate)
         {
            if(_loc3_ && Boolean(param1))
            {
            }
         }
      }
      
      public function get stroke() : IStroke
      {
         return IStroke(this.strokes[0]);
      }
      
      public function set stroke(param1:IStroke) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.strokes = [param1,param1,param1,param1,param1,param1];
         }
      }
      
      public function get strokes() : Array
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:IStroke = null;
         var _loc1_:Array = [];
         var _loc3_:int = 0;
         for each(_loc2_ in this.edgesArray)
         {
            if(_loc6_ || Boolean(_loc3_))
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function set strokes(param1:Array) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(param1)
            {
               if(!(_loc3_ && _loc2_))
               {
                  this.edgesArray = Vector.<IStroke>(param1);
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr71);
               }
            }
            else
            {
               this.edgesArray = new Vector.<IStroke>();
               if(_loc2_)
               {
                  addr62:
                  this.invalidateStyles();
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr71);
               }
            }
            render();
            addr71:
            if(autoUpdate)
            {
               if(_loc3_)
               {
               }
            }
            return;
         }
         §§goto(addr62);
      }
      
      override protected function renderLogic(param1:Boolean = true) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(!hasParent);
            if(!_loc2_)
            {
               §§push(§§pop());
               if(!(_loc2_ && _loc2_))
               {
                  if(§§pop())
                  {
                     if(_loc3_ || param1)
                     {
                        §§pop();
                        if(_loc3_)
                        {
                           §§push(!renderAsOrphan);
                           if(_loc2_ && _loc3_)
                           {
                           }
                           addr94:
                           if(!§§pop())
                           {
                              if(_loc3_)
                              {
                                 §§goto(addr97);
                              }
                           }
                           addr108:
                           this.drawGeometry();
                           if(!_loc2_)
                           {
                              validateSize();
                              if(!_loc2_)
                              {
                                 as3isolib_internal::bSizeInvalidated = false;
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    this.as3isolib_internal::bSytlesInvalidated = false;
                                    if(_loc2_)
                                    {
                                    }
                                 }
                              }
                              §§goto(addr141);
                           }
                           §§goto(addr138);
                        }
                        addr72:
                        §§push(this.as3isolib_internal::bSytlesInvalidated);
                        if(!(_loc2_ && _loc2_))
                        {
                           §§push(§§pop());
                           if(!(_loc2_ && param1))
                           {
                              §§goto(addr89);
                           }
                        }
                        §§goto(addr94);
                     }
                  }
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§goto(addr72);
                     }
                  }
                  else
                  {
                     §§push(Boolean(as3isolib_internal::bSizeInvalidated));
                     if(_loc3_)
                     {
                        §§push(§§pop());
                     }
                  }
                  §§goto(addr108);
               }
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr94);
               }
               addr89:
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     §§push(this.validateGeometry());
                  }
                  addr97:
                  throw new Error("validation of geometry failed.");
               }
               addr138:
               super.renderLogic(param1);
               addr141:
               return;
            }
            §§pop();
            if(!_loc2_)
            {
               §§goto(addr72);
            }
            §§goto(addr94);
         }
      }
      
      protected function validateGeometry() : Boolean
      {
         return true;
      }
      
      protected function drawGeometry() : void
      {
      }
      
      public function invalidateStyles() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this.as3isolib_internal::bSytlesInvalidated = true;
            if(_loc2_ || _loc1_)
            {
            }
            §§goto(addr65);
         }
         if(!as3isolib_internal::bInvalidateEventDispatched)
         {
            if(_loc2_)
            {
               dispatchEvent(new IsoEvent(IsoEvent.INVALIDATE));
               if(_loc2_ || _loc1_)
               {
               }
            }
            as3isolib_internal::bInvalidateEventDispatched = true;
         }
         addr65:
      }
      
      override public function get isInvalidated() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(Boolean(as3isolib_internal::bSizeInvalidated));
            if(_loc1_)
            {
               §§push(§§pop());
               if(!_loc2_)
               {
                  if(!§§pop())
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  addr61:
                  §§push(§§pop());
               }
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                     §§pop();
                  }
               }
               §§goto(addr71);
            }
            §§pop();
            if(_loc1_ || Boolean(this))
            {
               §§push(Boolean(as3isolib_internal::bPositionInvalidated));
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr61);
               }
               addr70:
               addr71:
               return §§pop();
               §§push(§§pop());
            }
         }
         §§push(this.as3isolib_internal::bSytlesInvalidated);
         if(_loc1_)
         {
            §§goto(addr70);
         }
         §§goto(addr71);
      }
      
      override public function clone() : *
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:IIsoPrimitive = super.clone() as IIsoPrimitive;
         if(!_loc2_)
         {
            _loc1_.fills = this.fills;
            if(!_loc2_)
            {
               _loc1_.strokes = this.strokes;
               if(_loc2_)
               {
               }
            }
            _loc1_.styleType = this.styleType;
         }
         return _loc1_;
      }
   }
}

