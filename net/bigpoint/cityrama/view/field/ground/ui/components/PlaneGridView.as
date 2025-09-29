package net.bigpoint.cityrama.view.field.ground.ui.components
{
   import as3isolib.core.IIsoContainer;
   import as3isolib.display.IsoGroup;
   import as3isolib.display.primitive.IsoRectangle;
   import as3isolib.graphics.SolidColorFill;
   
   public class PlaneGridView extends IsoGroup
   {
      private var _tileWidthNumber:int;
      
      private var _tileHeightNumber:int;
      
      private var _tileSize:Number;
      
      private var _color:uint = 65280;
      
      private var _paramsSet:Boolean;
      
      public function PlaneGridView()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
         }
      }
      
      public function setGridSize(param1:int, param2:int, param3:Number) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc4_:Boolean = false;
         if(!_loc6_)
         {
            §§push(this._tileWidthNumber);
            if(_loc5_ || Boolean(param2))
            {
               §§push(param1);
               if(_loc5_ || Boolean(param3))
               {
                  §§push(§§pop() == §§pop());
                  if(_loc5_)
                  {
                     §§push(!§§pop());
                     if(!_loc6_)
                     {
                        §§push(§§pop());
                        if(_loc5_)
                        {
                           addr75:
                           if(!§§pop())
                           {
                              if(!_loc6_)
                              {
                                 §§pop();
                                 addr87:
                                 if(_loc5_)
                                 {
                                    §§push(this._tileWidthNumber);
                                 }
                                 §§push(this._tileSize == param3);
                                 if(!_loc6_)
                                 {
                                    addr93:
                                    §§push(!§§pop());
                                 }
                              }
                           }
                           §§push(§§pop());
                        }
                        if(!§§pop())
                        {
                           if(_loc6_ && Boolean(param1))
                           {
                           }
                           §§goto(addr93);
                        }
                     }
                     addr84:
                     §§pop();
                     if(_loc5_)
                     {
                        §§goto(addr87);
                     }
                     §§goto(addr102);
                  }
                  if(§§pop())
                  {
                     if(!(_loc6_ && Boolean(this)))
                     {
                        §§goto(addr102);
                     }
                     addr139:
                     this.drawBuildingGrid();
                     if(_loc6_)
                     {
                     }
                     §§goto(addr102);
                  }
                  §§goto(addr143);
               }
               addr52:
               §§push(§§pop() == §§pop());
               if(!(_loc6_ && Boolean(param2)))
               {
                  §§push(!§§pop());
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     §§goto(addr75);
                  }
               }
               §§goto(addr84);
            }
            §§goto(addr52);
            §§push(param1);
         }
         this._tileSize = param3;
         if(_loc5_ || Boolean(this))
         {
            §§goto(addr139);
         }
         addr143:
         this._paramsSet = true;
         addr102:
         this._tileWidthNumber = param1;
         if(_loc5_ || Boolean(param3))
         {
            this._tileHeightNumber = param2;
            if(_loc6_ && Boolean(param3))
            {
            }
         }
      }
      
      private function drawBuildingGrid() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:IsoRectangle = null;
         var _loc3_:* = 0;
         if(!_loc4_)
         {
            this.removeAllChildren();
         }
         var _loc2_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc2_);
            loop1:
            while(true)
            {
               §§push(this._tileWidthNumber);
               loop2:
               while(true)
               {
                  if(§§pop() >= §§pop())
                  {
                     if(_loc4_ && Boolean(_loc2_))
                     {
                     }
                     break;
                  }
                  §§push(0);
                  if(_loc5_ || Boolean(_loc1_))
                  {
                     _loc3_ = §§pop();
                     if(!_loc4_)
                     {
                        addr121:
                        do
                        {
                           §§push(_loc3_);
                        }
                        while(_loc5_ || Boolean(_loc2_));
                        
                        continue loop1;
                        addr121:
                     }
                  }
                  while(true)
                  {
                     §§push(this._tileHeightNumber);
                     if(!_loc5_)
                     {
                        break;
                     }
                     if(§§pop() >= §§pop())
                     {
                        if(_loc5_ || Boolean(this))
                        {
                           _loc2_++;
                           if(!_loc5_)
                           {
                              break loop2;
                           }
                        }
                        continue loop0;
                     }
                     _loc1_ = new IsoRectangle();
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        _loc1_.width = this._tileSize;
                        if(_loc5_)
                        {
                           _loc1_.length = this._tileSize;
                           if(!_loc4_)
                           {
                              _loc1_.x = _loc2_ * this._tileSize;
                              if(_loc5_ || Boolean(this))
                              {
                                 _loc1_.y = _loc3_ * this._tileSize;
                                 if(_loc5_ || Boolean(_loc1_))
                                 {
                                 }
                              }
                              §§goto(addr121);
                           }
                           _loc1_.fill = new SolidColorFill(this._color,0.5);
                           if(!(_loc4_ && Boolean(_loc3_)))
                           {
                              this.addChild(_loc1_);
                              if(_loc4_ && Boolean(_loc3_))
                              {
                              }
                           }
                           §§goto(addr121);
                        }
                     }
                     _loc3_++;
                     §§goto(addr121);
                  }
                  continue;
                  this.render();
                  break;
               }
               return;
            }
         }
      }
      
      public function set color(param1:uint) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:IIsoContainer = null;
         if(_loc5_ || Boolean(_loc2_))
         {
            this._color = param1;
            if(_loc5_)
            {
            }
            §§goto(addr42);
         }
         if(this._paramsSet)
         {
            if(!_loc6_)
            {
               this.drawBuildingGrid();
            }
            addr42:
            for each(_loc2_ in this.displayListChildrenArray)
            {
               if(_loc5_)
               {
                  if(_loc2_ is IsoRectangle)
                  {
                     if(_loc5_)
                     {
                        (_loc2_ as IsoRectangle).fill = new SolidColorFill(this._color,0.5);
                     }
                  }
               }
            }
            if(_loc5_)
            {
               addr85:
               this.render();
            }
            return;
         }
         §§goto(addr85);
      }
      
      public function set visible(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.container.visible = param1;
         }
      }
   }
}

