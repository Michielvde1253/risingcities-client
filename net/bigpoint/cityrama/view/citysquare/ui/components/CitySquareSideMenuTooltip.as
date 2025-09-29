package net.bigpoint.cityrama.view.citysquare.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorBubbleComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class CitySquareSideMenuTooltip extends Group
   {
      private var _1378241396bubble:RentCollectorBubbleComponent;
      
      private var _1221270899header:LocaLabel;
      
      private var _177936123infoText:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function CitySquareSideMenuTooltip()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.width = 250;
                  if(_loc2_)
                  {
                     this.minHeight = 90;
                     if(!(_loc1_ && _loc2_))
                     {
                        this.mxmlContent = [this._CitySquareSideMenuTooltip_Group2_c()];
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.addEventListener("creationComplete",this.___CitySquareSideMenuTooltip_Group1_creationComplete);
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.header.text = LocaUtils.getString("rcl.misc.citySquareSideMenu","rcl.misc.citySquareSideMenu.header.capital");
            if(_loc2_)
            {
            }
            §§goto(addr31);
         }
         this.infoText.text = LocaUtils.getString("rcl.misc.citySquareSideMenu","rcl.misc.citySquareSideMenu.infotext");
         addr31:
      }
      
      private function _CitySquareSideMenuTooltip_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._CitySquareSideMenuTooltip_Group3_c()];
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr76);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr76);
            }
         }
         addr76:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquareSideMenuTooltip_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._CitySquareSideMenuTooltip_RentCollectorBubbleComponent1_i(),this._CitySquareSideMenuTooltip_HGroup1_c(),this._CitySquareSideMenuTooltip_BriskImageDynaLib4_c(),this._CitySquareSideMenuTooltip_HGroup2_c(),this._CitySquareSideMenuTooltip_VGroup1_c()];
               if(_loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareSideMenuTooltip_RentCollectorBubbleComponent1_i() : RentCollectorBubbleComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RentCollectorBubbleComponent = new RentCollectorBubbleComponent();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.bottom = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.right = 0;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.id = "bubble";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(!_loc3_)
                           {
                              _loc1_.document = this;
                              if(_loc2_ || _loc2_)
                              {
                              }
                           }
                        }
                     }
                  }
               }
               this.bubble = _loc1_;
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr99);
         }
         BindingManager.executeBindings(this,"bubble",this.bubble);
         addr99:
         return _loc1_;
      }
      
      private function _CitySquareSideMenuTooltip_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
               _loc1_.left = 5;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.right = 15;
                  if(_loc2_)
                  {
                  }
                  addr110:
                  _loc1_.document = this;
                  §§goto(addr113);
               }
               addr77:
               _loc1_.height = 30;
               if(_loc3_)
               {
               }
               §§goto(addr113);
            }
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.top = 9;
                  if(_loc2_)
                  {
                  }
                  addr113:
                  return _loc1_;
               }
               addr105:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr110);
                  }
               }
               §§goto(addr110);
            }
            §§goto(addr77);
         }
         _loc1_.mxmlContent = [this._CitySquareSideMenuTooltip_BriskImageDynaLib1_c(),this._CitySquareSideMenuTooltip_BriskImageDynaLib2_c(),this._CitySquareSideMenuTooltip_BriskImageDynaLib3_c()];
         if(_loc3_ || _loc2_)
         {
            §§goto(addr105);
         }
         §§goto(addr110);
      }
      
      private function _CitySquareSideMenuTooltip_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
               if(!_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               §§goto(addr62);
            }
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _CitySquareSideMenuTooltip_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr78);
            }
            §§goto(addr73);
         }
         _loc1_.percentWidth = 90;
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ || _loc2_)
            {
               addr73:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr78);
                  }
               }
               §§goto(addr78);
            }
         }
         addr78:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquareSideMenuTooltip_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr73);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr73);
            }
         }
         addr73:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquareSideMenuTooltip_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_icon_attention";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.left = -8;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.top = -10;
                     if(_loc2_)
                     {
                     }
                     addr78:
                     _loc1_.document = this;
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr78);
               }
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareSideMenuTooltip_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.left = 5;
            if(_loc2_)
            {
            }
            §§goto(addr57);
         }
         _loc1_.top = 11;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.right = 10;
            if(_loc3_)
            {
               _loc1_.height = 30;
               if(_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr91);
            }
         }
         addr57:
         _loc1_.horizontalAlign = "center";
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._CitySquareSideMenuTooltip_LocaLabel1_i()];
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               addr91:
               _loc1_.document = this;
            }
         }
         addr94:
         return _loc1_;
      }
      
      private function _CitySquareSideMenuTooltip_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "eventName";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.maxWidth = 170;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(!_loc2_)
                  {
                     _loc1_.id = "header";
                     if(!(_loc2_ && _loc2_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  addr94:
                  BindingManager.executeBindings(this,"header",this.header);
               }
               this.header = _loc1_;
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr94);
               }
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareSideMenuTooltip_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.left = 5;
            if(_loc2_)
            {
               _loc1_.right = 15;
               if(_loc3_)
               {
               }
               §§goto(addr61);
            }
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_ || _loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.paddingTop = 45;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr61);
               }
               addr61:
               _loc1_.minHeight = 30;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._CitySquareSideMenuTooltip_LocaLabel2_i(),this._CitySquareSideMenuTooltip_Group4_c()];
                  addr66:
                  if(_loc2_ || _loc2_)
                  {
                     addr87:
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && _loc2_))
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
               return _loc1_;
            }
            §§goto(addr87);
         }
         §§goto(addr66);
      }
      
      private function _CitySquareSideMenuTooltip_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 60;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.styleName = "residentialCycleText";
               if(_loc3_)
               {
               }
               §§goto(addr73);
            }
            _loc1_.id = "infoText";
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr83);
            }
            §§goto(addr73);
         }
         addr73:
         this.infoText = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            addr83:
            BindingManager.executeBindings(this,"infoText",this.infoText);
         }
         return _loc1_;
      }
      
      private function _CitySquareSideMenuTooltip_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.height = 5;
            if(_loc2_)
            {
            }
            §§goto(addr47);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr47);
            }
         }
         addr47:
         _loc1_.document = this;
         return _loc1_;
      }
      
      public function ___CitySquareSideMenuTooltip_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bubble() : RentCollectorBubbleComponent
      {
         return this._1378241396bubble;
      }
      
      public function set bubble(param1:RentCollectorBubbleComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1378241396bubble;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bubble",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._1378241396bubble = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  §§goto(addr65);
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : LocaLabel
      {
         return this._1221270899header;
      }
      
      public function set header(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1221270899header;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1221270899header = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get infoText() : LocaLabel
      {
         return this._177936123infoText;
      }
      
      public function set infoText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._177936123infoText;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._177936123infoText = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoText",_loc2_,param1));
         addr67:
      }
   }
}

