package net.bigpoint.cityrama.view.common.components
{
   import mx.events.PropertyChangeEvent;
   
   public class DynamicPlusButton extends ConfirmablePlusButton
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || DynamicPlusButton)
      {
         _skinParts = {
            "sparkle":false,
            "plusIcon":false,
            "labelDisplay":false,
            "iconDisplay":false,
            "iconAsset":true
         };
      }
      
      public var iconAsset:BriskImageDynaLib;
      
      public var sparkle:BriskImageDynaLib;
      
      private var _iconLibName:String;
      
      private var _iconImageName:String;
      
      private var _showSparkle:Boolean = false;
      
      private var _inactive:Boolean;
      
      public function DynamicPlusButton()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get iconImageName() : String
      {
         return this._iconImageName;
      }
      
      private function set _1757393395iconImageName(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            if(param1 != this._iconImageName)
            {
               if(_loc2_ || _loc2_)
               {
                  this._iconImageName = param1;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§push(this.iconAsset);
               if(!_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr64:
               §§pop().dynaBmpSourceName = this._iconImageName;
            }
            return;
         }
         §§goto(addr64);
         §§push(this.iconAsset);
      }
      
      [Bindable(event="propertyChange")]
      public function get iconLibName() : String
      {
         return this._iconLibName;
      }
      
      private function set _474884105iconLibName(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(param1 != this._iconLibName)
            {
               if(_loc3_)
               {
               }
               addr46:
               §§push(this.iconAsset);
               if(_loc3_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        addr63:
                        §§push(this.iconAsset);
                     }
                  }
               }
               §§pop().dynaLibName = this._iconLibName;
            }
            return;
         }
         this._iconLibName = param1;
         if(_loc3_)
         {
            §§goto(addr46);
         }
         §§goto(addr63);
      }
      
      public function get showSparkle() : Boolean
      {
         return this._showSparkle;
      }
      
      public function set showSparkle(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._showSparkle = param1;
            if(!_loc3_)
            {
               §§push(this.sparkle);
               if(!(_loc3_ && param1))
               {
                  if(§§pop())
                  {
                     if(_loc2_ || _loc2_)
                     {
                        §§push(this.sparkle);
                        if(_loc2_ || Boolean(this))
                        {
                           §§push(param1);
                           if(_loc2_)
                           {
                              §§pop().visible = §§pop();
                              if(_loc2_ || _loc2_)
                              {
                              }
                           }
                           addr74:
                           §§pop().includeInLayout = §§pop();
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                     }
                     invalidateDisplayList();
                  }
                  return;
               }
               addr73:
               §§goto(addr74);
               §§push(param1);
            }
         }
         §§goto(addr73);
         §§push(this.sparkle);
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param2)))
         {
            super.partAdded(param1,param2);
            if(!(_loc4_ && Boolean(param1)))
            {
               if(param2 == plusIcon)
               {
                  addr123:
                  if(_loc3_)
                  {
                     plusIcon.visible = _showPlus;
                     if(!_loc4_)
                     {
                        plusIcon.includeInLayout = _showPlus;
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                     else
                     {
                        addr107:
                        §§push(this.sparkle);
                        if(_loc3_)
                        {
                           §§push(this._showSparkle);
                           if(!(_loc4_ && Boolean(param2)))
                           {
                              §§pop().visible = §§pop();
                              if(_loc4_)
                              {
                              }
                           }
                           addr127:
                           §§pop().includeInLayout = §§pop();
                        }
                     }
                     addr125:
                     §§goto(addr127);
                     §§push(this._showSparkle);
                  }
                  §§goto(addr125);
                  §§push(this.sparkle);
               }
               else if(param2 == this.iconAsset)
               {
                  if(_loc3_)
                  {
                     §§push(this.iconAsset);
                     if(!_loc4_)
                     {
                        §§push(this._iconImageName);
                        if(!_loc4_)
                        {
                           §§pop().dynaBmpSourceName = §§pop();
                           if(_loc4_)
                           {
                           }
                           addr88:
                        }
                        addr80:
                        §§pop().dynaLibName = §§pop();
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§goto(addr88);
                        }
                     }
                     addr78:
                     §§goto(addr80);
                     §§push(this._iconLibName);
                  }
               }
               else if(param2 == this.sparkle)
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr107);
                  }
                  §§goto(addr123);
               }
               return;
            }
         }
         §§goto(addr78);
         §§push(this.iconAsset);
      }
      
      public function set inactive(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._inactive = param1;
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.commitProperties();
            if(_loc1_)
            {
               if(plusIcon)
               {
                  if(_loc1_ || _loc1_)
                  {
                     plusIcon.visible = _showPlus;
                  }
               }
               else
               {
                  §§push(this.iconAsset);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                        }
                        addr79:
                        §§push(this.iconAsset);
                     }
                     else
                     {
                        §§push(this.sparkle);
                        if(_loc1_)
                        {
                           if(§§pop())
                           {
                              if(_loc1_ || _loc2_)
                              {
                                 addr106:
                                 §§push(this.sparkle);
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§push(this._showSparkle);
                                    if(!_loc2_)
                                    {
                                       §§pop().visible = §§pop();
                                       if(_loc1_)
                                       {
                                       }
                                    }
                                    addr126:
                                    §§pop().includeInLayout = §§pop();
                                 }
                              }
                              §§goto(addr122);
                           }
                           §§goto(addr127);
                        }
                     }
                  }
                  addr83:
                  §§pop().dynaLibName = this._iconLibName;
                  if(_loc2_)
                  {
                     §§goto(addr106);
                  }
               }
               §§goto(addr127);
               §§push(this._showSparkle);
            }
            §§push(this.iconAsset);
            if(!_loc2_)
            {
               §§push(this._iconImageName);
               if(!_loc2_)
               {
                  §§pop().dynaBmpSourceName = §§pop();
                  if(_loc1_ || Boolean(this))
                  {
                     §§goto(addr79);
                  }
                  §§goto(addr127);
               }
            }
            §§goto(addr83);
         }
         addr127:
         if(!_loc2_)
         {
            plusIcon.includeInLayout = _showPlus;
            if(_loc2_ && _loc2_)
            {
               addr122:
               §§push(this.sparkle);
            }
         }
      }
      
      public function get inactive() : Boolean
      {
         return this._inactive;
      }
      
      public function set iconLibName(param1:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this.iconLibName;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._474884105iconLibName = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconLibName",_loc2_,param1));
               }
            }
         }
      }
      
      public function set iconImageName(param1:String) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this.iconImageName;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1757393395iconImageName = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconImageName",_loc2_,param1));
            }
         }
      }
   }
}

