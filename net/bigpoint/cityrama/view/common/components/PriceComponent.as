package net.bigpoint.cityrama.view.common.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class PriceComponent extends Group
   {
      private var _2008488570ImageContainer:HGroup;
      
      private var _3226745icon:BriskImageDynaLib;
      
      private var _1055687225textLabel:LocaLabel;
      
      private var _1595195676visualOK:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _priceLabel:String;
      
      private var _affordable:Boolean = true;
      
      private var _isDirtyPrice:Boolean;
      
      private var _isDirtyAffordable:Boolean;
      
      private var _currencyType:String;
      
      public function PriceComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr40);
         }
         mx_internal::_document = this;
         if(!_loc2_)
         {
            this.mxmlContent = [this._PriceComponent_HGroup1_i()];
         }
         addr40:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.commitProperties();
            if(!(_loc1_ && _loc2_))
            {
               §§push(this._isDirtyPrice);
               if(_loc2_ || _loc1_)
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                  }
                  addr66:
                  §§push(this._isDirtyAffordable);
                  if(!(_loc1_ && _loc1_))
                  {
                     if(§§pop())
                     {
                        addr122:
                        if(!(_loc1_ && _loc2_))
                        {
                           §§push(this._affordable);
                        }
                        this._isDirtyAffordable = false;
                     }
                  }
               }
               if(§§pop())
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     §§push(this.visualOK);
                     if(!_loc1_)
                     {
                        §§push("checkmark_green");
                        if(!_loc1_)
                        {
                           §§pop().dynaBmpSourceName = §§pop();
                           if(_loc2_)
                           {
                           }
                           §§goto(addr122);
                        }
                     }
                     addr114:
                     §§pop().dynaBmpSourceName = §§pop();
                     if(_loc2_ || _loc1_)
                     {
                        §§goto(addr122);
                     }
                  }
                  §§goto(addr122);
               }
               else
               {
                  §§push(this.visualOK);
               }
               §§goto(addr114);
               §§push("checkmark_gray");
            }
            this.textLabel.text = this._priceLabel;
            if(_loc2_)
            {
               this._isDirtyPrice = false;
               if(!(_loc1_ && _loc2_))
               {
                  §§goto(addr66);
               }
            }
         }
      }
      
      public function set currencyType(param1:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            if(param1 != this._currencyType)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
               var _loc2_:* = param1;
               if(!(_loc4_ && _loc3_))
               {
                  §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§push(_loc2_);
                     if(_loc3_ || _loc3_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc3_)
                           {
                           }
                           addr222:
                           switch(§§pop())
                           {
                              case 0:
                                 §§push(this.icon);
                                 if(_loc3_)
                                 {
                                    §§push("gui_popups_productionPopup_new");
                                    if(!_loc3_)
                                    {
                                       addr85:
                                       §§pop().dynaLibName = §§pop();
                                       if(_loc3_ || _loc3_)
                                       {
                                          §§push(this.icon);
                                          if(_loc3_)
                                          {
                                             addr97:
                                             §§push("educationpoint_icon");
                                             if(!(_loc4_ && _loc3_))
                                             {
                                                §§pop().dynaBmpSourceName = §§pop();
                                                if(_loc3_ || _loc3_)
                                                {
                                                   break;
                                                }
                                                §§goto(addr147);
                                             }
                                          }
                                          §§goto(addr150);
                                       }
                                       break;
                                    }
                                    §§pop().dynaLibName = §§pop();
                                    if(_loc3_)
                                    {
                                       §§push(this.icon);
                                       if(!(_loc4_ && Boolean(_loc2_)))
                                       {
                                          §§push("icon_paper_gloves");
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             §§pop().dynaBmpSourceName = §§pop();
                                             if(_loc4_ && Boolean(_loc2_))
                                             {
                                             }
                                             break;
                                          }
                                          addr139:
                                          §§pop().dynaLibName = §§pop();
                                          if(_loc4_ && _loc3_)
                                          {
                                          }
                                          break;
                                       }
                                       addr150:
                                       §§pop().dynaBmpSourceName = §§pop();
                                       if(_loc4_ && Boolean(_loc2_))
                                       {
                                       }
                                       break;
                                    }
                                    addr147:
                                    §§push(this.icon);
                                    addr131:
                                    §§push("gui_popups_paperPopup");
                                    if(_loc3_ || Boolean(param1))
                                    {
                                       §§goto(addr139);
                                    }
                                    §§goto(addr150);
                                 }
                                 addr149:
                                 §§goto(addr150);
                                 §§push("cc_icon_medium");
                              case 1:
                                 §§push(this.icon);
                                 if(!(_loc4_ && Boolean(_loc2_)))
                                 {
                                    §§push("gui_infield_gui_infolayer");
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       §§goto(addr85);
                                    }
                                    §§goto(addr139);
                                 }
                                 §§goto(addr97);
                              default:
                                 §§push(this.icon);
                                 if(_loc3_ || _loc3_)
                                 {
                                    §§goto(addr131);
                                 }
                                 §§goto(addr149);
                           }
                        }
                        else
                        {
                           §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                        }
                        addr209:
                        §§push(1);
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           addr217:
                        }
                        §§goto(addr222);
                     }
                     addr208:
                     if(§§pop() === §§pop())
                     {
                        §§goto(addr209);
                     }
                     else
                     {
                        §§push(2);
                     }
                     §§goto(addr222);
                  }
                  §§goto(addr208);
                  §§push(_loc2_);
               }
               §§push(0);
               if(!(_loc3_ || Boolean(_loc2_)))
               {
                  §§goto(addr217);
               }
               §§goto(addr222);
               addr29:
            }
            return;
         }
         this._currencyType = param1;
         §§goto(addr29);
      }
      
      public function get currencyType() : String
      {
         return this._currencyType;
      }
      
      public function set priceLabel(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._priceLabel))
            {
               if(!_loc2_)
               {
                  this._priceLabel = param1;
                  if(_loc2_)
                  {
                  }
               }
               addr46:
               invalidateProperties();
            }
            §§goto(addr48);
         }
         this._isDirtyPrice = true;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr46);
         }
         addr48:
      }
      
      public function set affordable(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._affordable))
            {
               if(_loc3_)
               {
                  this._affordable = param1;
                  if(_loc2_)
                  {
                  }
               }
               this._isDirtyAffordable = true;
               if(!(_loc2_ && _loc3_))
               {
                  invalidateProperties();
               }
            }
         }
      }
      
      public function get priceLabel() : String
      {
         return this._priceLabel;
      }
      
      public function get affordable() : Boolean
      {
         return this._affordable;
      }
      
      private function _PriceComponent_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr40);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr40);
         }
         addr40:
         _loc1_.percentWidth = 100;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._PriceComponent_LocaLabel1_i(),this._PriceComponent_BriskImageDynaLib1_i(),this._PriceComponent_BriskImageDynaLib2_i()];
            if(!_loc2_)
            {
               _loc1_.id = "ImageContainer";
               if(_loc3_)
               {
               }
            }
            §§goto(addr106);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr106);
            }
            §§goto(addr100);
         }
         this.ImageContainer = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            addr100:
            BindingManager.executeBindings(this,"ImageContainer",this.ImageContainer);
            §§goto(addr106);
         }
         addr106:
         return _loc1_;
      }
      
      private function _PriceComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.styleName = "postitHeaderAlignRight";
            if(!_loc3_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(!_loc3_)
               {
                  _loc1_.setStyle("verticalAlign","middle");
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr57:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr94);
                  }
               }
               _loc1_.document = this;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr94);
            }
            _loc1_.id = "textLabel";
            if(_loc2_)
            {
               §§goto(addr57);
            }
            §§goto(addr94);
         }
         this.textLabel = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr94);
         }
         addr94:
         BindingManager.executeBindings(this,"textLabel",this.textLabel);
         return _loc1_;
      }
      
      private function _PriceComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "cc_icon_medium";
               if(_loc3_)
               {
               }
               §§goto(addr79);
            }
            _loc1_.id = "icon";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            this.icon = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr79);
         }
         BindingManager.executeBindings(this,"icon",this.icon);
         addr79:
         return _loc1_;
      }
      
      private function _PriceComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "checkmark_green";
               if(!_loc2_)
               {
                  _loc1_.id = "visualOK";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  §§goto(addr74);
               }
            }
            §§goto(addr69);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc3_))
         {
            addr69:
            this.visualOK = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         addr74:
         BindingManager.executeBindings(this,"visualOK",this.visualOK);
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get ImageContainer() : HGroup
      {
         return this._2008488570ImageContainer;
      }
      
      public function set ImageContainer(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2008488570ImageContainer;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2008488570ImageContainer = param1;
                  if(_loc4_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"ImageContainer",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3226745icon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._3226745icon = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get textLabel() : LocaLabel
      {
         return this._1055687225textLabel;
      }
      
      public function set textLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1055687225textLabel;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"textLabel",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1055687225textLabel = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr63:
            return;
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get visualOK() : BriskImageDynaLib
      {
         return this._1595195676visualOK;
      }
      
      public function set visualOK(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1595195676visualOK;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1595195676visualOK = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"visualOK",_loc2_,param1));
            }
         }
      }
   }
}

