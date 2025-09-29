package net.bigpoint.cityrama.model.field.ground
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.common.Cuboid;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class GridProxy extends Proxy
   {
      public static const NAME:String = "GridProxy";
      
      public static const MODE_SINGLE_SELECTION:String = "MODE_SINGLE_SELECTION";
      
      public static const STATUS_DEFINE_STARTPOINT:String = "STATUS_DEFINE_STARTPOINT";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         NAME = "GridProxy";
         if(_loc1_)
         {
            MODE_SINGLE_SELECTION = "MODE_SINGLE_SELECTION";
            if(!(_loc2_ && GridProxy))
            {
               STATUS_DEFINE_STARTPOINT = "STATUS_DEFINE_STARTPOINT";
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr62);
         }
      }
      
      public static const STATUS_DEFINE_ENDPOINT:String = "STATUS_DEFINE_ENDPOINT";
      
      addr62:
      
      private var _overrideStreets:Boolean;
      
      private var _playfieldProxy:PlayfieldProxy;
      
      private var _playfieldObjetcsProxy:PlayfieldObjectsProxy;
      
      private var _selectedCuboid:Cuboid;
      
      private var _snapping:Boolean;
      
      private var _itemSizeX:int;
      
      private var _itemSizeY:int;
      
      private var _itemSizeZ:int;
      
      private var _itemStartCooX:int;
      
      private var _itemStartCooY:int;
      
      private var _mode:String;
      
      private var _status:String;
      
      private var _devGridVisiblity:Boolean = false;
      
      private var _itemGridVisiblity:Boolean = false;
      
      private var _selectedRectangleIsFree:Boolean = true;
      
      public function GridProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(param1,param2);
            if(_loc4_)
            {
            }
            §§goto(addr51);
         }
         this._playfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
         if(_loc4_ || _loc3_)
         {
            §§goto(addr51);
         }
         addr51:
         this._playfieldObjetcsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         if(_loc4_ || _loc3_)
         {
            this._selectedCuboid = new Cuboid();
         }
      }
      
      public function get selectedCuboid() : Cuboid
      {
         return this._selectedCuboid.clone() as Cuboid;
      }
      
      public function setItemSize(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(!_loc7_)
         {
            §§push(this._selectedCuboid);
            if(!_loc7_)
            {
               var _loc5_:*;
               this._itemSizeX = _loc5_ = param1;
               if(_loc6_ || Boolean(param2))
               {
                  §§push(_loc5_);
                  if(!(_loc7_ && Boolean(this)))
                  {
                     if(!(_loc7_ && Boolean(param1)))
                     {
                        §§pop().width = §§pop();
                        if(_loc6_)
                        {
                           §§push(this._selectedCuboid);
                           if(_loc6_)
                           {
                              this._itemSizeY = _loc5_ = param2;
                              if(_loc6_)
                              {
                              }
                              addr97:
                              addr96:
                              §§push(_loc5_);
                              if(_loc6_ || Boolean(param2))
                              {
                              }
                              addr123:
                              §§pop().z = §§pop();
                              if(_loc6_)
                              {
                                 §§goto(addr126);
                              }
                           }
                        }
                        addr120:
                        §§goto(addr123);
                        §§push(this._selectedCuboid);
                        §§push(param4);
                     }
                     §§pop().depth = §§pop();
                     if(_loc6_ || Boolean(param2))
                     {
                        §§goto(addr120);
                     }
                     §§goto(addr126);
                  }
                  addr76:
                  if(!_loc7_)
                  {
                     §§pop().height = §§pop();
                     if(!(_loc7_ && Boolean(param1)))
                     {
                        §§push(this._selectedCuboid);
                        if(_loc6_)
                        {
                        }
                        §§goto(addr120);
                     }
                  }
                  §§goto(addr123);
               }
               §§push(_loc5_);
               if(!(_loc7_ && Boolean(this)))
               {
                  §§goto(addr76);
               }
               §§goto(addr97);
            }
            this._itemSizeZ = _loc5_ = param3;
            §§goto(addr96);
         }
         this.checkMatrix();
         addr126:
         sendNotification(ApplicationNotificationConstants.GROUND_ITEM_GRID_RESIZE);
         if(_loc6_ || Boolean(param3))
         {
         }
      }
      
      public function setPositionByMouse(param1:Number, param2:Number) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:* = int(Math.round(param1 - this._itemSizeX / 2));
         if(_loc7_)
         {
            §§push(int(Math.min(_loc3_,this._playfieldProxy.config.maxX - this._itemSizeX)));
            if(!(_loc6_ && Boolean(this)))
            {
               _loc3_ = §§pop();
               if(_loc7_)
               {
                  §§push(int(Math.max(_loc3_,0)));
                  if(_loc7_ || Boolean(this))
                  {
                  }
                  addr72:
                  var _loc4_:* = §§pop();
                  if(_loc7_)
                  {
                     §§push(int(Math.min(_loc4_,this._playfieldProxy.config.maxY - this._itemSizeY)));
                     if(_loc7_ || Boolean(param1))
                     {
                        _loc4_ = §§pop();
                        if(!_loc6_)
                        {
                           §§push(int(Math.max(_loc4_,0)));
                        }
                     }
                     _loc4_ = §§pop();
                     if(_loc7_)
                     {
                     }
                     addr122:
                     §§push(this._selectedCuboid);
                     if(_loc7_)
                     {
                        var _loc5_:*;
                        this._itemStartCooX = _loc5_ = _loc3_;
                        if(_loc7_)
                        {
                           §§push(_loc5_);
                           if(_loc7_)
                           {
                              if(_loc7_ || Boolean(param2))
                              {
                                 §§pop().x = §§pop();
                                 §§goto(addr171);
                              }
                              §§goto(addr163);
                           }
                           §§goto(addr162);
                        }
                        addr161:
                        addr162:
                        addr163:
                        §§pop().y = §§pop();
                        if(_loc7_ || Boolean(param1))
                        {
                           §§goto(addr171);
                        }
                        addr171:
                        if(!_loc6_)
                        {
                           §§push(this._selectedCuboid);
                        }
                        this.checkMatrix();
                        return;
                        §§push(_loc5_);
                     }
                     this._itemStartCooY = _loc5_ = _loc4_;
                     §§goto(addr161);
                  }
                  if(this._mode == MODE_SINGLE_SELECTION)
                  {
                     if(_loc7_ || Boolean(this))
                     {
                        §§goto(addr122);
                     }
                  }
                  §§goto(addr171);
               }
            }
            _loc3_ = §§pop();
         }
         §§goto(addr72);
         §§push(int(Math.max(Math.round(param2 - this._itemSizeY / 2),0)));
      }
      
      private function checkMatrix() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = false;
         if(_loc3_)
         {
            §§push(this._playfieldProxy.checkIfRectIsInUsablePlayfieldSize(this._selectedCuboid));
            if(!(_loc2_ && _loc2_))
            {
               if(!§§pop())
               {
                  if(_loc3_)
                  {
                     §§push(this._selectedRectangleIsFree);
                     if(_loc3_)
                     {
                        if(§§pop())
                        {
                           this._selectedRectangleIsFree = false;
                           if(_loc3_ || Boolean(this))
                           {
                              sendNotification(ApplicationNotificationConstants.GROUND_ITEM_STATE_CHANGED);
                              if(_loc2_)
                              {
                                 addr151:
                                 this._selectedRectangleIsFree = true;
                                 if(!(_loc2_ && _loc3_))
                                 {
                                    §§push(true);
                                    if(_loc3_)
                                    {
                                       addr164:
                                       _loc1_ = §§pop();
                                       if(_loc2_ && _loc3_)
                                       {
                                       }
                                       addr277:
                                       §§push(_loc1_);
                                    }
                                    else
                                    {
                                       addr217:
                                       if(§§pop())
                                       {
                                          if(_loc3_)
                                          {
                                             §§push(this._selectedRectangleIsFree);
                                             if(_loc3_)
                                             {
                                                if(!§§pop())
                                                {
                                                   if(!_loc2_)
                                                   {
                                                      addr227:
                                                      this._selectedRectangleIsFree = true;
                                                      if(_loc3_)
                                                      {
                                                      }
                                                      §§goto(addr269);
                                                   }
                                                   addr281:
                                                   sendNotification(ApplicationNotificationConstants.GROUND_ITEM_STATE_CHANGED);
                                                   §§goto(addr285);
                                                }
                                                addr243:
                                             }
                                             addr235:
                                             _loc1_ = §§pop();
                                             if(!(_loc2_ && Boolean(this)))
                                             {
                                                §§goto(addr243);
                                             }
                                             else
                                             {
                                                addr263:
                                                sendNotification(ApplicationNotificationConstants.GROUND_ITEM_STATE_CHANGED);
                                                if(_loc3_)
                                                {
                                                   §§goto(addr269);
                                                }
                                             }
                                             §§goto(addr285);
                                          }
                                          §§goto(addr277);
                                       }
                                       else
                                       {
                                          §§push(this._selectedRectangleIsFree);
                                          if(_loc3_)
                                          {
                                             §§goto(addr248);
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                           §§push(true);
                           if(_loc3_)
                           {
                              §§goto(addr235);
                           }
                           else
                           {
                              addr248:
                              if(§§pop())
                              {
                                 if(!_loc2_)
                                 {
                                    §§goto(addr251);
                                 }
                              }
                              §§goto(addr269);
                           }
                           return;
                        }
                        return;
                     }
                     addr278:
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§goto(addr281);
                        }
                     }
                     §§goto(addr281);
                  }
                  addr195:
                  sendNotification(ApplicationNotificationConstants.GROUND_ITEM_STATE_CHANGED);
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr206);
                  }
                  else
                  {
                     §§goto(addr243);
                  }
               }
               else
               {
                  §§push(this._selectedRectangleIsFree);
                  if(!_loc2_)
                  {
                     if(!§§pop())
                     {
                        if(_loc3_ || _loc3_)
                        {
                           this._selectedRectangleIsFree = true;
                           if(!(_loc2_ && _loc2_))
                           {
                              §§push(true);
                              if(_loc2_ && _loc1_)
                              {
                              }
                              §§goto(addr164);
                           }
                           addr251:
                           this._selectedRectangleIsFree = false;
                           if(!_loc2_)
                           {
                              §§goto(addr263);
                           }
                           else
                           {
                              §§goto(addr277);
                           }
                        }
                        addr185:
                        this._selectedRectangleIsFree = false;
                        if(_loc3_ || _loc2_)
                        {
                           §§goto(addr195);
                        }
                        §§goto(addr164);
                     }
                     §§goto(addr177);
                  }
               }
               if(§§pop())
               {
                  if(_loc3_ || _loc2_)
                  {
                     §§push(this._selectedRectangleIsFree);
                     if(!_loc2_)
                     {
                        if(!§§pop())
                        {
                           if(_loc3_ || _loc3_)
                           {
                              §§goto(addr151);
                           }
                           §§goto(addr281);
                        }
                     }
                  }
                  §§goto(addr209);
               }
               else
               {
                  §§push(this._selectedRectangleIsFree);
                  if(!_loc2_)
                  {
                     §§goto(addr177);
                  }
               }
               §§goto(addr278);
            }
            _loc1_ = §§pop();
            if(_loc3_)
            {
               addr177:
               §§push(this._overrideStreets);
               if(!_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        §§push(this._playfieldObjetcsProxy);
                        if(_loc3_ || _loc3_)
                        {
                           §§push(this._selectedCuboid);
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(§§pop().objectAtIsPlaneObjOrFree(§§pop()));
                              if(_loc3_ || _loc2_)
                              {
                              }
                              §§goto(addr248);
                           }
                           §§goto(addr235);
                        }
                        addr214:
                        §§push(§§pop().isFree(§§pop()));
                        if(!_loc2_)
                        {
                           §§goto(addr217);
                        }
                        §§goto(addr235);
                     }
                     addr209:
                     §§goto(addr164);
                  }
                  else
                  {
                     §§push(this._playfieldObjetcsProxy);
                  }
                  §§goto(addr214);
                  §§push(this._selectedCuboid);
               }
               if(§§pop())
               {
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr185);
                  }
                  §§goto(addr195);
               }
               addr206:
               return;
            }
            §§goto(addr227);
         }
         §§goto(addr209);
      }
      
      public function get tileGridVisiblity() : Boolean
      {
         return this._devGridVisiblity;
      }
      
      public function set tileGridVisiblity(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._devGridVisiblity = param1;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr42);
         }
         sendNotification(ApplicationNotificationConstants.GROUND_FIELD_GRID_VISIBILITY_CHANGED);
         addr42:
      }
      
      public function get itemGridVisiblity() : Boolean
      {
         return this._itemGridVisiblity;
      }
      
      public function set itemGridVisiblity(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._itemGridVisiblity = param1;
            if(_loc3_)
            {
            }
            §§goto(addr30);
         }
         sendNotification(ApplicationNotificationConstants.GROUND_ITEM_GRID_VISIBILITY_CHANGED);
         addr30:
      }
      
      public function get selectedRectangleIsFree() : Boolean
      {
         return this._selectedRectangleIsFree;
      }
      
      public function get mode() : String
      {
         return this._mode;
      }
      
      public function set mode(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._mode = param1;
         }
      }
      
      public function get status() : String
      {
         return this._status;
      }
      
      public function set status(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._status = param1;
         }
      }
      
      public function get mouseX() : int
      {
         return this._itemStartCooX;
      }
      
      public function get mouseY() : int
      {
         return this._itemStartCooY;
      }
      
      public function get itemSizeX() : int
      {
         return this._itemSizeX;
      }
      
      public function get itemSizeY() : int
      {
         return this._itemSizeY;
      }
      
      public function set snapping(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._snapping = param1;
         }
      }
      
      public function set overrideStreets(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._overrideStreets = param1;
         }
      }
   }
}

