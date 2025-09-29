package net.bigpoint.cityrama.view.mainMenu.ui.components
{
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.mainMenu.ui.events.QuadButtonEvent;
   import spark.components.ToggleButton;
   
   public class QuadToggleButton extends ToggleButton
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         _skinParts = {
            "labelDisplay":false,
            "iconDisplay":false,
            "badgeImage":false
         };
      }
      
      private var _inactive:Boolean;
      
      private var _blinking:Boolean;
      
      private var _dispatchChangeFlag:Boolean = true;
      
      public var badgeImage:BriskImageDynaLib;
      
      public function QuadToggleButton()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr27);
         }
         focusEnabled = false;
         addr27:
      }
      
      public function get inactive() : Boolean
      {
         return this._inactive;
      }
      
      public function set inactive(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1 != this._inactive)
            {
               if(!_loc2_)
               {
                  this._inactive = param1;
                  if(_loc3_ || param1)
                  {
                  }
               }
            }
            §§goto(addr41);
         }
         invalidateSkinState();
         addr41:
      }
      
      public function get blinking() : Boolean
      {
         return this._blinking;
      }
      
      public function set blinking(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1 != this._blinking)
            {
               if(_loc3_ || _loc3_)
               {
                  this._blinking = param1;
                  if(_loc3_ || param1)
                  {
                  }
               }
            }
            §§goto(addr46);
         }
         invalidateSkinState();
         addr46:
      }
      
      override public function set selected(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || param1)
         {
            if(super.selected != param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr42);
         }
         super.selected = param1;
         addr42:
      }
      
      override protected function getCurrentSkinState() : String
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:* = super.getCurrentSkinState();
         if(_loc4_)
         {
            §§push(_loc1_);
            if(!(_loc3_ && _loc3_))
            {
               §§push(§§pop().split("And").shift());
               if(!_loc3_)
               {
                  _loc1_ = §§pop();
               }
            }
            addr38:
            var _loc2_:* = §§pop();
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(this._blinking);
               if(_loc4_)
               {
                  §§push(§§pop());
                  if(_loc4_)
                  {
                     §§push(§§pop());
                     if(_loc4_ || _loc3_)
                     {
                        if(§§pop())
                        {
                           if(_loc4_)
                           {
                              §§pop();
                              if(!(_loc3_ && Boolean(_loc1_)))
                              {
                                 §§push(Boolean(enabled));
                                 if(_loc4_ || Boolean(_loc1_))
                                 {
                                 }
                                 addr151:
                                 if(§§pop())
                                 {
                                    if(_loc4_ || _loc3_)
                                    {
                                       addr159:
                                       §§push(_loc1_);
                                       if(_loc4_ || _loc3_)
                                       {
                                          addr169:
                                          _loc2_ = §§pop() + "AndInactive";
                                       }
                                       §§goto(addr171);
                                    }
                                 }
                              }
                              addr123:
                              §§push(this._inactive);
                              if(!_loc3_)
                              {
                                 §§push(§§pop());
                                 if(_loc4_)
                                 {
                                    §§push(§§pop());
                                 }
                              }
                              §§goto(addr151);
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc4_ || Boolean(this))
                           {
                              §§push(_loc1_);
                              if(_loc4_)
                              {
                                 §§push("AndBlinking");
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    §§push(§§pop() + §§pop());
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       _loc2_ = §§pop();
                                       if(_loc4_ || _loc3_)
                                       {
                                       }
                                    }
                                 }
                                 §§goto(addr169);
                              }
                              addr171:
                              return §§pop();
                           }
                        }
                        §§goto(addr123);
                     }
                     if(§§pop())
                     {
                        if(_loc4_)
                        {
                        }
                     }
                     §§goto(addr151);
                  }
               }
               §§pop();
               if(_loc4_ || _loc3_)
               {
                  §§goto(addr151);
                  §§push(Boolean(enabled));
               }
            }
            §§goto(addr159);
            §§push(_loc2_);
         }
         §§goto(addr38);
         §§push(super.getCurrentSkinState());
      }
      
      override protected function stateChanged(param1:String, param2:String, param3:Boolean) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc4_:* = null;
         var _loc5_:* = null;
         if(_loc6_ || Boolean(this))
         {
            §§push(param1);
            if(!(_loc7_ && Boolean(param1)))
            {
               if(!§§pop())
               {
                  if(!(_loc7_ && Boolean(this)))
                  {
                     §§push(this._dispatchChangeFlag);
                     if(!(_loc7_ && Boolean(this)))
                     {
                        if(§§pop())
                        {
                           if(!(_loc7_ && Boolean(param1)))
                           {
                              dispatchEvent(new QuadButtonEvent(QuadButtonEvent.SELECTION_CHANGED));
                              if(!_loc6_)
                              {
                                 addr216:
                                 if(this._dispatchChangeFlag)
                                 {
                                    if(!(_loc7_ && Boolean(this)))
                                    {
                                       dispatchEvent(new QuadButtonEvent(QuadButtonEvent.SELECTION_CHANGED));
                                       if(!_loc7_)
                                       {
                                          addr241:
                                       }
                                    }
                                 }
                                 else
                                 {
                                    this._dispatchChangeFlag = true;
                                    if(_loc7_)
                                    {
                                    }
                                 }
                              }
                           }
                           else
                           {
                              addr186:
                              §§push(param2);
                              if(_loc7_ && Boolean(this))
                              {
                              }
                              if(§§pop() != _loc5_)
                              {
                                 if(_loc6_ || Boolean(param1))
                                 {
                                    §§goto(addr216);
                                 }
                              }
                           }
                           addr247:
                           super.stateChanged(param1,param2,param3);
                        }
                        else
                        {
                           this._dispatchChangeFlag = true;
                           if(_loc6_ || Boolean(this))
                           {
                           }
                           §§goto(addr247);
                        }
                        §§goto(addr247);
                     }
                     else
                     {
                        addr159:
                        if(§§pop())
                        {
                           if(_loc7_)
                           {
                           }
                           §§goto(addr186);
                        }
                        else
                        {
                           §§push("normal");
                        }
                     }
                     addr175:
                     §§push(§§pop());
                     if(!(_loc7_ && Boolean(this)))
                     {
                        addr183:
                        _loc5_ = §§pop();
                        if(!_loc7_)
                        {
                           §§goto(addr186);
                        }
                        addr198:
                        dispatchEvent(new QuadButtonEvent(QuadButtonEvent.SELECTION_CHANGED));
                        if(_loc6_)
                        {
                           addr206:
                           §§goto(addr186);
                           §§push(_loc4_);
                        }
                        §§goto(addr216);
                     }
                  }
                  addr162:
                  §§push(param2);
                  if(_loc6_)
                  {
                     addr165:
                     §§push("And");
                     if(_loc6_)
                     {
                     }
                     if(§§pop() == §§pop())
                     {
                        if(!_loc7_)
                        {
                           §§goto(addr198);
                        }
                        §§goto(addr241);
                     }
                     §§goto(addr206);
                  }
                  addr173:
                  §§goto(addr175);
               }
               else
               {
                  §§push(param1);
                  if(!_loc7_)
                  {
                     §§push("And");
                     if(_loc6_ || Boolean(param1))
                     {
                        §§push(§§pop().split(§§pop()).length > 1);
                        if(_loc6_)
                        {
                           if(§§pop())
                           {
                              if(_loc6_ || Boolean(this))
                              {
                                 §§push(param1);
                                 if(_loc6_)
                                 {
                                    §§push("And");
                                    if(_loc6_)
                                    {
                                    }
                                 }
                                 addr139:
                                 _loc4_ = §§pop();
                                 if(_loc6_ || param3)
                                 {
                                    §§push(param2);
                                    if(_loc6_)
                                    {
                                    }
                                    §§goto(addr173);
                                 }
                                 §§goto(addr186);
                              }
                              §§goto(addr162);
                           }
                           else
                           {
                              §§push("normal");
                              if(!(_loc7_ && param3))
                              {
                                 addr131:
                                 §§push(§§pop());
                                 if(_loc6_ || Boolean(param2))
                                 {
                                    §§goto(addr139);
                                 }
                                 §§goto(addr165);
                              }
                           }
                           §§goto(addr175);
                        }
                        §§goto(addr216);
                     }
                     §§push(§§pop().split(§§pop()).pop());
                     if(!_loc7_)
                     {
                        §§goto(addr131);
                     }
                  }
                  §§push("And");
                  if(_loc6_)
                  {
                     §§push(§§pop().split(§§pop()).length > 1);
                     if(_loc6_)
                     {
                        §§goto(addr159);
                     }
                     §§goto(addr216);
                  }
               }
               §§push(§§pop().split(§§pop()).pop());
               if(!_loc7_)
               {
                  §§goto(addr162);
               }
               §§goto(addr183);
            }
            §§goto(addr165);
            §§push("downAndInactive");
         }
      }
      
      public function set showBadge(param1:Boolean) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            §§push(this.badgeImage);
            if(!(_loc4_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc3_ || _loc2_)
                  {
                     §§push(this.badgeImage);
                  }
               }
            }
            §§pop().visible = this.badgeImage.includeInLayout = param1;
         }
      }
      
      public function get showBadge() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.badgeImage);
            if(_loc1_)
            {
               if(§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               return false;
            }
            §§goto(addr24);
         }
         addr24:
         this.badgeImage;
         return §§pop().visible;
      }
      
      public function get dispatchChangeFlag() : Boolean
      {
         return this._dispatchChangeFlag;
      }
      
      public function set dispatchChangeFlag(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._dispatchChangeFlag = param1;
         }
      }
   }
}

