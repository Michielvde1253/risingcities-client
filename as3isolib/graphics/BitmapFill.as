package as3isolib.graphics
{
   import as3isolib.enum.IsoOrientation;
   import as3isolib.utils.IsoDrawingUtil;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Graphics;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedSuperclassName;
   
   public class BitmapFill implements IBitmapFill
   {
      private var bitmapData:BitmapData;
      
      private var sourceObject:Object;
      
      private var _orientation:Object;
      
      private var _orientationMatrix:Matrix;
      
      private var cTransform:ColorTransform;
      
      private var matrixObject:Matrix;
      
      private var bRepeat:Boolean;
      
      public var smooth:Boolean;
      
      public function BitmapFill(param1:Object, param2:Object = null, param3:Matrix = null, param4:ColorTransform = null, param5:Boolean = true, param6:Boolean = false)
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         if(_loc8_)
         {
            super();
            if(_loc8_ || Boolean(param3))
            {
               this.source = param1;
               if(_loc8_ || Boolean(param2))
               {
                  this.orientation = param2;
                  if(_loc8_ || Boolean(param1))
                  {
                     if(param3)
                     {
                        if(_loc8_)
                        {
                           this.matrix = param3;
                           if(_loc8_ || Boolean(param1))
                           {
                           }
                           addr78:
                           this.repeat = param5;
                           if(_loc7_)
                           {
                           }
                        }
                     }
                  }
                  this.colorTransform = param4;
                  if(!_loc7_)
                  {
                     §§goto(addr78);
                  }
               }
               this.smooth = param6;
            }
         }
      }
      
      public function get source() : Object
      {
         return this.sourceObject;
      }
      
      public function set source(param1:Object) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:DisplayObject = null;
         var _loc3_:Class = null;
         if(!(_loc4_ && Boolean(this)))
         {
            this.sourceObject = param1;
            if(_loc5_)
            {
               if(this.bitmapData)
               {
                  if(_loc5_ || Boolean(param1))
                  {
                     this.bitmapData.dispose();
                     if(_loc5_)
                     {
                        this.bitmapData = null;
                        if(_loc5_ || Boolean(_loc2_))
                        {
                        }
                        addr158:
                        this.bitmapData = Bitmap(param1).bitmapData;
                        if(!_loc5_)
                        {
                           addr180:
                           _loc2_ = DisplayObject(param1);
                        }
                        §§goto(addr211);
                     }
                  }
                  §§goto(addr166);
               }
               §§push(param1 is BitmapData);
               if(_loc5_ || Boolean(_loc3_))
               {
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        this.bitmapData = BitmapData(param1);
                        if(_loc4_ && Boolean(_loc3_))
                        {
                        }
                     }
                  }
               }
               addr155:
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§goto(addr158);
                  }
                  addr166:
                  addr211:
                  §§push(!this.bitmapData);
                  if(_loc5_)
                  {
                     §§push(§§pop());
                     if(_loc5_ || Boolean(this))
                     {
                        if(§§pop())
                        {
                           if(!_loc4_)
                           {
                              §§pop();
                              if(_loc5_)
                              {
                                 §§push(Boolean(_loc2_));
                                 if(_loc5_)
                                 {
                                 }
                              }
                              addr242:
                              §§push(_loc2_.width > 0);
                              if(_loc5_)
                              {
                                 §§push(§§pop());
                              }
                           }
                        }
                        if(§§pop())
                        {
                           if(!(_loc4_ && Boolean(_loc3_)))
                           {
                              §§goto(addr242);
                           }
                           addr267:
                           this.bitmapData = new BitmapData(_loc2_.width,_loc2_.height);
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              this.bitmapData.draw(_loc2_,new Matrix(),this.cTransform);
                              if(_loc4_)
                              {
                              }
                              §§goto(addr309);
                           }
                        }
                        addr299:
                        if(this.cTransform)
                        {
                           if(_loc5_ || Boolean(param1))
                           {
                              §§goto(addr309);
                           }
                        }
                        §§goto(addr309);
                     }
                     if(§§pop())
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                     addr264:
                     if(§§pop())
                     {
                        if(!_loc4_)
                        {
                           §§goto(addr267);
                        }
                        §§goto(addr309);
                     }
                     §§goto(addr299);
                  }
                  §§pop();
                  if(_loc5_)
                  {
                     §§goto(addr264);
                     §§push(_loc2_.height > 0);
                  }
                  addr309:
                  this.bitmapData.colorTransform(this.bitmapData.rect,this.cTransform);
                  return;
               }
               §§push(param1 is DisplayObject);
               if(_loc5_)
               {
                  addr172:
                  if(§§pop())
                  {
                     if(_loc5_ || Boolean(_loc3_))
                     {
                        §§goto(addr180);
                     }
                     else
                     {
                        addr192:
                        _loc3_ = Class(getDefinitionByName(String(param1)));
                        if(!_loc4_)
                        {
                           if(!_loc3_)
                           {
                           }
                           addr209:
                        }
                        _loc2_ = new _loc3_();
                        §§goto(addr209);
                     }
                  }
                  else
                  {
                     §§push(param1 is String);
                  }
               }
               if(!§§pop())
               {
                  return;
               }
               if(!_loc4_)
               {
                  §§goto(addr192);
               }
               §§goto(addr158);
            }
            return;
         }
         §§push(param1 is Class);
         if(_loc5_ || Boolean(_loc2_))
         {
            if(§§pop())
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  _loc3_ = Class(param1);
                  if(_loc5_)
                  {
                     if(getQualifiedSuperclassName(_loc3_) == "flash.display::BitmapData")
                     {
                        if(!_loc4_)
                        {
                           this.bitmapData = new _loc3_(1,1);
                           if(_loc4_)
                           {
                           }
                        }
                     }
                     _loc2_ = new _loc3_();
                     if(_loc4_ && Boolean(param1))
                     {
                     }
                     §§goto(addr299);
                  }
                  return;
               }
               §§goto(addr158);
            }
            else
            {
               §§push(param1 is Bitmap);
               if(_loc4_)
               {
               }
               §§goto(addr172);
            }
            §§goto(addr158);
         }
         §§goto(addr155);
      }
      
      public function get orientation() : Object
      {
         return this._orientation;
      }
      
      public function set orientation(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._orientation = param1;
            if(_loc2_)
            {
               if(!param1)
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     return;
                  }
                  addr150:
               }
               else
               {
                  §§push(param1 is String);
                  if(!_loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                        }
                        addr77:
                        §§push(param1 == IsoOrientation.XZ);
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           addr89:
                           addr88:
                           if(!§§pop())
                           {
                              if(_loc2_)
                              {
                              }
                           }
                           addr101:
                           if(§§pop())
                           {
                              if(_loc2_)
                              {
                                 this._orientationMatrix = IsoDrawingUtil.getIsoMatrix(param1 as String);
                                 if(_loc3_ && Boolean(param1))
                                 {
                                 }
                              }
                           }
                           else
                           {
                              this._orientationMatrix = null;
                              if(_loc3_)
                              {
                                 §§goto(addr150);
                              }
                           }
                        }
                     }
                     else
                     {
                        §§push(param1 is Matrix);
                     }
                     addr135:
                     if(!§§pop())
                     {
                        throw new Error("value is not of type String or Matrix");
                     }
                     if(!_loc3_)
                     {
                        addr138:
                        this._orientationMatrix = Matrix(param1);
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                     §§goto(addr150);
                  }
                  §§pop();
                  if(!_loc3_)
                  {
                     §§push(param1 == IsoOrientation.YZ);
                     if(!_loc3_)
                     {
                        §§goto(addr101);
                     }
                     else
                     {
                        §§goto(addr135);
                     }
                  }
                  §§goto(addr138);
               }
               return;
            }
            §§goto(addr101);
         }
         §§push(param1 == IsoOrientation.XY);
         if(_loc2_)
         {
            §§push(§§pop());
            if(_loc2_ || Boolean(this))
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                     §§pop();
                     if(_loc2_)
                     {
                        §§goto(addr77);
                     }
                     §§goto(addr138);
                  }
                  §§goto(addr101);
               }
            }
            §§goto(addr89);
         }
         §§goto(addr88);
      }
      
      public function get colorTransform() : ColorTransform
      {
         return this.cTransform;
      }
      
      public function set colorTransform(param1:ColorTransform) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.cTransform = param1;
            if(_loc3_ || Boolean(param1))
            {
            }
            §§goto(addr73);
         }
         §§push(Boolean(this.bitmapData));
         if(!(_loc2_ && Boolean(this)))
         {
            if(§§pop())
            {
               if(!_loc2_)
               {
                  §§pop();
                  if(_loc3_ || Boolean(param1))
                  {
                     §§push(Boolean(this.cTransform));
                  }
                  §§goto(addr73);
               }
            }
         }
         if(§§pop())
         {
            if(!_loc2_)
            {
               §§goto(addr73);
            }
         }
         addr73:
         this.bitmapData.colorTransform(this.bitmapData.rect,this.cTransform);
      }
      
      public function get matrix() : Matrix
      {
         return this.matrixObject;
      }
      
      public function set matrix(param1:Matrix) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.matrixObject = param1;
         }
      }
      
      public function get repeat() : Boolean
      {
         return this.bRepeat;
      }
      
      public function set repeat(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.bRepeat = param1;
         }
      }
      
      public function begin(param1:Graphics) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Matrix = new Matrix();
         if(!_loc4_)
         {
            if(this._orientationMatrix)
            {
               if(_loc3_)
               {
                  _loc2_.concat(this._orientationMatrix);
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            if(this.matrix)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               §§goto(addr74);
            }
            §§goto(addr65);
         }
         _loc2_.concat(this.matrix);
         if(_loc3_)
         {
            addr65:
            param1.beginBitmapFill(this.bitmapData,_loc2_,this.repeat,this.smooth);
            §§goto(addr74);
         }
         addr74:
      }
      
      public function end(param1:Graphics) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            param1.endFill();
         }
      }
      
      public function clone() : IFill
      {
         return new BitmapFill(this.source,this.orientation,this.matrix,this.colorTransform,this.repeat,this.smooth);
      }
   }
}

