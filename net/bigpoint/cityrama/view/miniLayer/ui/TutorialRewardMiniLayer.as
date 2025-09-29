package net.bigpoint.cityrama.view.miniLayer.ui
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.miniLayer.vo.TutorialRewardMiniLayerVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.common.components.TextValueWithImage_GroupComponent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class TutorialRewardMiniLayer extends MiniLayerWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         _skinParts = {
            "moveArea":false,
            "sparkle":false,
            "closeButton":false,
            "controlBarGroup":false,
            "attentionSign":false,
            "contentGroup":false,
            "titleDisplay":false
         };
      }
      
      private var _97921but:MultistateButton;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _1963343900headerReward:LocaLabel;
      
      private var _3321844line:BriskImageDynaLib;
      
      private var _273241018mainGroup:HGroup;
      
      private var _2112922897polaroidImage:BriskImageDynaLib;
      
      private var _1690973142rewardLeft:TextValueWithImage_GroupComponent;
      
      private var _886220845rewardRight:TextValueWithImage_GroupComponent;
      
      private var _1170720944tutorialRewardComponent:StickyNoteComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:TutorialRewardMiniLayerVo;
      
      public function TutorialRewardMiniLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
            }
            §§goto(addr67);
         }
         this.width = 540;
         if(!(_loc2_ && _loc2_))
         {
            this.height = 313;
            if(!_loc2_)
            {
               this.showSparkle = true;
               if(_loc1_)
               {
                  §§goto(addr67);
               }
            }
         }
         addr67:
         this.mxmlContentFactory = new DeferredInstanceFromFunction(this._TutorialRewardMiniLayer_Array1_c);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc3_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.commitProperties();
            if(_loc1_ || _loc1_)
            {
               this.title = ResourceManager.getInstance().getString(String("rcl.miniLayer.tutorialreward"),String("rcl.miniLayer.tutorialreward.title"));
               if(_loc1_)
               {
                  this.flavourText.text = ResourceManager.getInstance().getString(String("rcl.miniLayer.tutorialreward"),String("rcl.miniLayer.tutorialreward.flavour"));
                  if(_loc1_ || Boolean(this))
                  {
                     this.but.label = ResourceManager.getInstance().getString(String("rcl.miniLayer.tutorialreward"),String("rcl.miniLayer.tutorialreward.button"));
                     if(_loc2_)
                     {
                     }
                  }
                  addr114:
                  addr116:
                  §§push(this.rewardLeft.visual);
                  if(!(_loc2_ && _loc2_))
                  {
                     addr160:
                     §§push("xpresso_icon_clean");
                     if(!(_loc2_ && _loc2_))
                     {
                        §§pop().dynaBmpSourceName = §§pop();
                        addr156:
                        if(_loc1_)
                        {
                           addr142:
                           §§push(this.rewardRight);
                           if(_loc1_)
                           {
                              addr148:
                              §§pop().textLabel.text = "5x";
                              if(_loc1_ || Boolean(this))
                              {
                              }
                           }
                           addr158:
                           §§push(§§pop().visual);
                        }
                        §§goto(addr158);
                        §§push(this.rewardRight);
                     }
                     §§pop().dynaBmpSourceName = §§pop();
                  }
                  §§goto(addr160);
                  §§push("dd_button_icon");
               }
               this.headerReward.text = ResourceManager.getInstance().getString(String("rcl.miniLayer.tutorialreward"),String("rcl.miniLayer.tutorialreward.output"));
               if(_loc2_)
               {
               }
               §§goto(addr142);
            }
            §§push(this.rewardLeft);
            if(_loc1_)
            {
               §§push(§§pop().textLabel);
               if(_loc1_ || _loc2_)
               {
                  §§push("10x");
                  if(_loc1_)
                  {
                     §§pop().text = §§pop();
                     if(!_loc2_)
                     {
                        §§goto(addr114);
                     }
                     §§goto(addr156);
                  }
               }
               §§goto(addr148);
            }
            §§goto(addr116);
         }
      }
      
      public function setData(param1:TutorialRewardMiniLayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_)
               {
                  this._data = param1;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               this.invalidateProperties();
            }
         }
      }
      
      private function _TutorialRewardMiniLayer_Array1_c() : Array
      {
         return [this._TutorialRewardMiniLayer_HGroup1_i()];
      }
      
      private function _TutorialRewardMiniLayer_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.paddingTop = -4;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.paddingBottom = 45;
                  if(_loc3_)
                  {
                  }
                  addr62:
                  _loc1_.horizontalAlign = "left";
                  if(_loc3_)
                  {
                     _loc1_.gap = 0;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr86);
                  }
                  _loc1_.mxmlContent = [this._TutorialRewardMiniLayer_Group1_c(),this._TutorialRewardMiniLayer_VGroup1_c()];
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§goto(addr86);
                  }
                  §§goto(addr108);
               }
               §§goto(addr123);
            }
            this.mainGroup = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               addr123:
               BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
            }
            §§goto(addr86);
         }
         _loc1_.paddingLeft = 14;
         if(_loc3_)
         {
            §§goto(addr62);
         }
         addr86:
         _loc1_.id = "mainGroup";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  addr108:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._TutorialRewardMiniLayer_Group2_c(),this._TutorialRewardMiniLayer_BriskImageDynaLib3_c()];
            if(_loc3_)
            {
            }
            §§goto(addr45);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr45);
            }
         }
         addr45:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.top = 5;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
               }
            }
            _loc1_.mxmlContent = [this._TutorialRewardMiniLayer_BriskImageDynaLib1_c(),this._TutorialRewardMiniLayer_BriskImageDynaLib2_i()];
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr70);
            }
         }
         _loc1_.document = this;
         addr70:
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_polaroidframe";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
               }
               addr73:
               _loc1_.document = this;
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr73);
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "quest_polaroid_gift";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.verticalCenter = -1;
                  if(!_loc2_)
                  {
                     _loc1_.horizontalCenter = -1;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr110);
                  }
                  _loc1_.id = "polaroidImage";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr94);
            }
            §§goto(addr77);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr77:
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
                  addr94:
                  this.polaroidImage = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                     BindingManager.executeBindings(this,"polaroidImage",this.polaroidImage);
                  }
                  §§goto(addr110);
               }
               addr110:
               return _loc1_;
            }
         }
         §§goto(addr94);
      }
      
      private function _TutorialRewardMiniLayer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "postit_tape_top";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.top = 0;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.width = 130;
                     if(_loc3_)
                     {
                     }
                     addr88:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr91);
            }
            _loc1_.horizontalCenter = -1;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr91);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr88);
            }
         }
         addr91:
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "left";
               if(_loc3_)
               {
                  _loc1_.verticalAlign = "top";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.mxmlContent = [this._TutorialRewardMiniLayer_Group3_c(),this._TutorialRewardMiniLayer_VGroup3_c()];
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               addr78:
               _loc1_.document = this;
            }
            §§goto(addr81);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr78);
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._TutorialRewardMiniLayer_BriskImageDynaLib4_c(),this._TutorialRewardMiniLayer_BriskImageDynaLib5_c(),this._TutorialRewardMiniLayer_HGroup2_c()];
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr67);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr67:
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "moneylayer_bubble";
               if(_loc2_)
               {
               }
               §§goto(addr46);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               §§goto(addr46);
            }
         }
         addr46:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.top = -14;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.left = 10;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.measuredWidth = 0;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.measuredHeight = 0;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  _loc1_.dynaLibName = "gui_popups_questPopup";
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.dynaBmpSourceName = "quest_bubble_icon_trophy";
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.left = 40;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.top = -12;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.horizontalAlign = "left";
                  if(!_loc3_)
                  {
                     _loc1_.gap = 0;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr75);
               }
               §§goto(addr70);
            }
         }
         _loc1_.mxmlContent = [this._TutorialRewardMiniLayer_VGroup2_c()];
         if(_loc2_)
         {
            addr70:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr75);
               }
            }
            §§goto(addr75);
         }
         addr75:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.gap = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._TutorialRewardMiniLayer_Group4_c(),this._TutorialRewardMiniLayer_LocaLabel1_i()];
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr70);
            }
         }
         _loc1_.document = this;
         addr70:
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 46;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr44);
            }
         }
         _loc1_.document = this;
         addr44:
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.maxWidth = 200;
            if(_loc3_)
            {
               _loc1_.maxHeight = 65;
               if(_loc3_)
               {
               }
               §§goto(addr96);
            }
            _loc1_.styleName = "miniLayerFlavourText";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.setStyle("textAlign","center");
               if(_loc2_)
               {
               }
               addr80:
               this.flavourText = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr90:
                  BindingManager.executeBindings(this,"flavourText",this.flavourText);
               }
               §§goto(addr96);
            }
            _loc1_.id = "flavourText";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  addr96:
                  return _loc1_;
               }
               §§goto(addr80);
            }
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            §§goto(addr80);
         }
         §§goto(addr90);
      }
      
      private function _TutorialRewardMiniLayer_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || _loc2_)
            {
               _loc1_.paddingLeft = 6;
               if(!_loc2_)
               {
                  _loc1_.paddingTop = -8;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.gap = -14;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               _loc1_.mxmlContent = [this._TutorialRewardMiniLayer_StickyNoteComponent1_i(),this._TutorialRewardMiniLayer_Group6_c(),this._TutorialRewardMiniLayer_MultistateButton1_i()];
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr93);
         }
         _loc1_.document = this;
         addr93:
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_)
         {
            _loc1_.width = 274;
            if(_loc3_)
            {
               _loc1_.height = 96;
               if(_loc3_ || Boolean(this))
               {
               }
            }
            _loc1_.tapeLeft = true;
            if(!_loc2_)
            {
               _loc1_.tapeRight = true;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr65:
               _loc1_.id = "tutorialRewardComponent";
               if(_loc3_)
               {
                  addr70:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  addr92:
                  this.tutorialRewardComponent = _loc1_;
                  if(!_loc2_)
                  {
                     addr97:
                     BindingManager.executeBindings(this,"tutorialRewardComponent",this.tutorialRewardComponent);
                  }
               }
               _loc1_.document = this;
               if(!_loc2_)
               {
                  §§goto(addr92);
               }
               §§goto(addr97);
            }
            _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._TutorialRewardMiniLayer_Array10_c);
            if(_loc3_)
            {
               §§goto(addr65);
            }
            §§goto(addr70);
         }
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_Array10_c() : Array
      {
         return [this._TutorialRewardMiniLayer_VGroup4_c(),this._TutorialRewardMiniLayer_HGroup3_c()];
      }
      
      private function _TutorialRewardMiniLayer_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.paddingTop = -4;
               if(_loc3_)
               {
                  _loc1_.gap = 0;
                  if(_loc2_)
                  {
                  }
                  addr58:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
            §§goto(addr66);
         }
         _loc1_.mxmlContent = [this._TutorialRewardMiniLayer_LocaLabel2_i(),this._TutorialRewardMiniLayer_BriskImageDynaLib6_i()];
         if(!_loc2_)
         {
            §§goto(addr58);
         }
         addr66:
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               §§goto(addr84);
            }
            _loc1_.maxHeight = 20;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.styleName = "postitBlueHeader";
               if(!_loc3_)
               {
                  _loc1_.setStyle("textAlign","center");
                  if(_loc2_)
                  {
                     _loc1_.id = "headerReward";
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr84);
                  }
               }
               §§goto(addr84);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr89);
            }
         }
         addr84:
         this.headerReward = _loc1_;
         if(_loc2_)
         {
            addr89:
            BindingManager.executeBindings(this,"headerReward",this.headerReward);
         }
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_paperPopup";
               if(_loc2_)
               {
               }
               addr79:
               _loc1_.document = this;
               if(_loc3_)
               {
                  addr84:
                  this.line = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr95);
               }
               BindingManager.executeBindings(this,"line",this.line);
               §§goto(addr95);
            }
            _loc1_.dynaBmpSourceName = "head_line";
            if(_loc2_ && _loc2_)
            {
            }
            addr95:
            return _loc1_;
         }
         _loc1_.id = "line";
         if(_loc3_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr79);
               }
            }
         }
         §§goto(addr84);
      }
      
      private function _TutorialRewardMiniLayer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.paddingLeft = 6;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.paddingTop = 18;
               if(_loc3_)
               {
               }
               §§goto(addr80);
            }
            _loc1_.gap = 0;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr80);
         }
         _loc1_.mxmlContent = [this._TutorialRewardMiniLayer_TextValueWithImage_GroupComponent1_i(),this._TutorialRewardMiniLayer_Group5_c(),this._TutorialRewardMiniLayer_TextValueWithImage_GroupComponent2_i()];
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr80);
         }
         addr80:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_TextValueWithImage_GroupComponent1_i() : TextValueWithImage_GroupComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TextValueWithImage_GroupComponent = new TextValueWithImage_GroupComponent();
         if(_loc3_ || _loc3_)
         {
            _loc1_.id = "rewardLeft";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  addr69:
                  BindingManager.executeBindings(this,"rewardLeft",this.rewardLeft);
               }
               addr59:
               this.rewardLeft = _loc1_;
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr69);
               }
            }
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr59);
            }
         }
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.width = 4;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_TextValueWithImage_GroupComponent2_i() : TextValueWithImage_GroupComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TextValueWithImage_GroupComponent = new TextValueWithImage_GroupComponent();
         if(_loc3_)
         {
            _loc1_.id = "rewardRight";
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr70);
               }
            }
            §§goto(addr59);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc2_))
         {
            addr59:
            this.rewardRight = _loc1_;
            if(_loc3_)
            {
               addr64:
               BindingManager.executeBindings(this,"rewardRight",this.rewardRight);
            }
            addr70:
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _TutorialRewardMiniLayer_Group6_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.height = 20;
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _TutorialRewardMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.styleName = "confirm";
            if(_loc3_ || _loc3_)
            {
               _loc1_.showSparkle = true;
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc2_)
                  {
                     _loc1_.width = 184;
                     if(!_loc2_)
                     {
                        _loc1_.label = "Button";
                        if(!_loc2_)
                        {
                           _loc1_.id = "but";
                           if(!_loc2_)
                           {
                              if(!_loc1_.document)
                              {
                                 if(_loc2_ && _loc2_)
                                 {
                                 }
                              }
                           }
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr105);
            }
            §§goto(addr99);
         }
         this.but = _loc1_;
         if(_loc3_)
         {
            addr99:
            BindingManager.executeBindings(this,"but",this.but);
            §§goto(addr105);
         }
         addr105:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get but() : MultistateButton
      {
         return this._97921but;
      }
      
      public function set but(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._97921but;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._97921but = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"but",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._800887486flavourText;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._800887486flavourText = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerReward() : LocaLabel
      {
         return this._1963343900headerReward;
      }
      
      public function set headerReward(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1963343900headerReward;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerReward",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1963343900headerReward = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr53);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get line() : BriskImageDynaLib
      {
         return this._3321844line;
      }
      
      public function set line(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3321844line;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._3321844line = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"line",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : HGroup
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._273241018mainGroup;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._273241018mainGroup = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
               addr69:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr69);
            }
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get polaroidImage() : BriskImageDynaLib
      {
         return this._2112922897polaroidImage;
      }
      
      public function set polaroidImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2112922897polaroidImage;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     addr65:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"polaroidImage",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._2112922897polaroidImage = param1;
         if(_loc4_)
         {
            §§goto(addr54);
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardLeft() : TextValueWithImage_GroupComponent
      {
         return this._1690973142rewardLeft;
      }
      
      public function set rewardLeft(param1:TextValueWithImage_GroupComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1690973142rewardLeft;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr54:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardLeft",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1690973142rewardLeft = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§goto(addr48);
         }
         §§goto(addr54);
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardRight() : TextValueWithImage_GroupComponent
      {
         return this._886220845rewardRight;
      }
      
      public function set rewardRight(param1:TextValueWithImage_GroupComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._886220845rewardRight;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
               }
            }
            §§goto(addr68);
         }
         this._886220845rewardRight = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardRight",_loc2_,param1));
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get tutorialRewardComponent() : StickyNoteComponent
      {
         return this._1170720944tutorialRewardComponent;
      }
      
      public function set tutorialRewardComponent(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1170720944tutorialRewardComponent;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1170720944tutorialRewardComponent = param1;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tutorialRewardComponent",_loc2_,param1));
            }
         }
      }
   }
}

