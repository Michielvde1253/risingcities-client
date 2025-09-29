package net.bigpoint.cityrama.view.miniLayer.ui
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Bounce;
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.mastery.MasteryBonusVo;
   import net.bigpoint.cityrama.model.mastery.MasteryChallengeCompletedMiniLayerVo;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.miniLayer.components.MasteryRewardMinilayerItemRenderer;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.skins.ImprovementEfficiencyListSkin;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class MasteryChallengeCompletedMiniLayer extends MiniLayerWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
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
      
      private var _949820541flavourLabel:LocaLabel;
      
      private var _1105049158headerTextLabel:LocaLabel;
      
      private var _85291001masteryStar0:BriskImageDynaLib;
      
      private var _85291000masteryStar1:BriskImageDynaLib;
      
      private var _85290999masteryStar2:BriskImageDynaLib;
      
      private var _85290998masteryStar3:BriskImageDynaLib;
      
      private var _85290997masteryStar4:BriskImageDynaLib;
      
      private var _1690977389rewardList:List;
      
      private var _1768858175rewardTrophy:BriskImageDynaLib;
      
      private var _1804648195rewardsHeadTextLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _starIcons:Vector.<BriskImageDynaLib>;
      
      private var _data:MasteryChallengeCompletedMiniLayerVo;
      
      private var _dataDirty:Boolean;
      
      public function MasteryChallengeCompletedMiniLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.width = 540;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  addr75:
                  this.addEventListener("creationComplete",this.___MasteryChallengeCompletedMiniLayer_MiniLayerWindow1_creationComplete);
               }
               this.height = 313;
               if(_loc2_)
               {
               }
            }
            this.mxmlContentFactory = new DeferredInstanceFromFunction(this._MasteryChallengeCompletedMiniLayer_Array1_c);
            if(_loc1_ || _loc2_)
            {
               §§goto(addr75);
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc2_)
                  {
                     return;
                  }
               }
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            title = LocaUtils.getString("rcl.miniLayer.masterychallengecomplete","rcl.miniLayer.masterychallengecomplete.title.capital");
            if(_loc2_)
            {
            }
            §§goto(addr51);
         }
         this.rewardsHeadTextLabel.text = LocaUtils.getString("rcl.miniLayer.masterychallengecomplete","rcl.miniLayer.masterychallengecomplete.stats.header");
         if(_loc2_)
         {
            §§goto(addr51);
         }
         addr51:
         TweenMax.to(this,0,{"glowFilter":{
            "color":14140033,
            "alpha":1,
            "blurX":32,
            "blurY":32,
            "strength":1.8
         }});
      }
      
      public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._data = param1 as MasteryChallengeCompletedMiniLayerVo;
                  if(_loc2_)
                  {
                  }
               }
               this._dataDirty = true;
               if(_loc2_)
               {
                  invalidateProperties();
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc1_:* = false;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:BriskImageDynaLib = null;
         var _loc5_:ArrayCollection = null;
         var _loc6_:MasteryBonusVo = null;
         if(!(_loc9_ && Boolean(_loc3_)))
         {
            super.commitProperties();
            if(!(_loc9_ && Boolean(_loc2_)))
            {
               §§push(this._dataDirty);
               if(_loc10_ || Boolean(_loc3_))
               {
                  if(§§pop())
                  {
                     addr169:
                     addr154:
                     if(!(_loc9_ && _loc1_))
                     {
                        this._dataDirty = false;
                        if(!_loc9_)
                        {
                           §§push(false);
                        }
                     }
                     §§push(0);
                     if(_loc10_)
                     {
                        _loc3_ = §§pop();
                     }
                     addr174:
                     for each(_loc4_ in this.starIcons)
                     {
                        if(_loc10_)
                        {
                           if(_loc3_ < _loc2_)
                           {
                              if(!(_loc9_ && Boolean(_loc3_)))
                              {
                                 TweenMax.to(_loc4_,_loc3_ + 0.3,{
                                    "autoAlpha":1,
                                    "delay":1
                                 });
                                 if(!_loc10_)
                                 {
                                    continue;
                                 }
                              }
                           }
                        }
                        _loc3_++;
                     }
                     if(!_loc9_)
                     {
                        TweenMax.to(this.rewardTrophy,1,{
                           "scaleX":1,
                           "scaleY":1,
                           "alpha":1,
                           "ease":Bounce.easeOut,
                           "delay":1
                        });
                        if(!_loc9_)
                        {
                           TweenMax.to(this.rewardTrophy,0,{
                              "scaleX":5,
                              "scaleY":5,
                              "alpha":0
                           });
                        }
                     }
                     _loc5_ = new ArrayCollection();
                     if(_loc10_ || _loc1_)
                     {
                        var _loc7_:int = 0;
                        if(_loc10_ || Boolean(_loc3_))
                        {
                           for each(_loc6_ in this._data.rewards)
                           {
                              if(!_loc9_)
                              {
                                 _loc5_.addItem(_loc6_);
                              }
                           }
                        }
                        if(_loc10_)
                        {
                           this.rewardList.dataProvider = _loc5_;
                        }
                     }
                  }
                  return;
               }
               _loc1_ = §§pop();
               if(_loc10_ || _loc1_)
               {
                  §§push(this._data.completedMasteryChallengeIndex);
                  if(_loc10_)
                  {
                     §§push(§§pop());
                     if(_loc10_)
                     {
                        _loc2_ = §§pop();
                        if(_loc10_ || Boolean(_loc2_))
                        {
                           this.headerTextLabel.text = LocaUtils.getString("rcl.miniLayer.masterychallengecomplete","rcl.miniLayer.masterychallengecomplete.header.capital",[_loc2_]);
                           if(!(_loc9_ && _loc1_))
                           {
                              §§push(_loc2_);
                           }
                        }
                     }
                     if(§§pop() == 5)
                     {
                        if(_loc10_ || Boolean(_loc2_))
                        {
                        }
                     }
                     else
                     {
                        §§push(this.flavourLabel);
                     }
                     addr161:
                     §§pop().text = LocaUtils.getString("rcl.miniLayer.masterychallengecomplete","rcl.miniLayer.masterychallengecomplete.layerText.normal.flavor");
                     addr157:
                     if(!(_loc9_ && Boolean(_loc2_)))
                     {
                        §§goto(addr169);
                     }
                  }
                  §§goto(addr174);
               }
            }
            addr173:
            §§goto(addr169);
            §§push(0);
         }
         §§push(this.flavourLabel);
         if(!(_loc9_ && _loc1_))
         {
            §§push(LocaUtils.getString("rcl.miniLayer.masterychallengecomplete","rcl.miniLayer.masterychallengecomplete.layerText.finished.flavor"));
            if(!(_loc9_ && Boolean(_loc3_)))
            {
               §§pop().text = §§pop();
               if(!(_loc9_ && Boolean(_loc2_)))
               {
                  §§goto(addr154);
               }
            }
            §§goto(addr173);
         }
         else
         {
            §§goto(addr157);
         }
      }
      
      private function get starIcons() : Vector.<BriskImageDynaLib>
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            if(this._starIcons == null)
            {
               if(!_loc1_)
               {
                  this._starIcons = new <BriskImageDynaLib>[this.masteryStar0,this.masteryStar1,this.masteryStar2,this.masteryStar3,this.masteryStar4];
               }
            }
         }
         return this._starIcons;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_Array1_c() : Array
      {
         return [this._MasteryChallengeCompletedMiniLayer_VGroup1_c(),this._MasteryChallengeCompletedMiniLayer_BriskImageDynaLib13_i()];
      }
      
      private function _MasteryChallengeCompletedMiniLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_Group1_c(),this._MasteryChallengeCompletedMiniLayer_HGroup3_c(),this._MasteryChallengeCompletedMiniLayer_LocaLabel2_i(),this._MasteryChallengeCompletedMiniLayer_Group3_c()];
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr84);
               }
               §§goto(addr81);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr81:
               _loc1_.document = this;
               §§goto(addr84);
            }
         }
         addr84:
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_HGroup1_c(),this._MasteryChallengeCompletedMiniLayer_HGroup2_c()];
               if(_loc2_)
               {
               }
               addr57:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr57);
               }
            }
         }
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.height = 35;
               if(_loc2_ || _loc2_)
               {
               }
               addr80:
               _loc1_.document = this;
               §§goto(addr83);
            }
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_BlueBarComponent1_c()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               addr83:
               return _loc1_;
            }
         }
         §§goto(addr80);
      }
      
      private function _MasteryChallengeCompletedMiniLayer_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.width = 430;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr62);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
               }
               _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_LocaLabel1_i()];
               addr72:
               if(_loc3_ || Boolean(this))
               {
                  addr91:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
            _loc1_.horizontalAlign = "center";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.height = 35;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.paddingTop = 2;
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr72);
                  }
               }
            }
            §§goto(addr91);
         }
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "StatusBarStyle";
            if(_loc3_ || _loc2_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.maxWidth = 356;
                  if(_loc3_)
                  {
                     _loc1_.text = "DEV: HEADLINE";
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.id = "headerTextLabel";
                        if(_loc3_)
                        {
                        }
                        addr89:
                        this.headerTextLabel = _loc1_;
                        if(!_loc2_)
                        {
                           addr94:
                           BindingManager.executeBindings(this,"headerTextLabel",this.headerTextLabel);
                        }
                     }
                  }
                  addr84:
                  _loc1_.document = this;
                  if(!_loc2_)
                  {
                     §§goto(addr89);
                  }
                  §§goto(addr94);
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr84);
               }
               §§goto(addr94);
            }
            §§goto(addr89);
         }
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.height = 50;
               if(_loc3_)
               {
               }
               §§goto(addr78);
            }
            _loc1_.horizontalAlign = "center";
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_Group2_c()];
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr78);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         addr78:
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_HGroup4_c(),this._MasteryChallengeCompletedMiniLayer_HGroup5_c()];
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr65);
            }
            §§goto(addr62);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr62:
               _loc1_.document = this;
               §§goto(addr65);
            }
         }
         addr65:
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr68);
               }
            }
         }
         _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_BriskImageDynaLib1_c(),this._MasteryChallengeCompletedMiniLayer_BriskImageDynaLib2_c(),this._MasteryChallengeCompletedMiniLayer_BriskImageDynaLib3_c(),this._MasteryChallengeCompletedMiniLayer_BriskImageDynaLib4_c(),this._MasteryChallengeCompletedMiniLayer_BriskImageDynaLib5_c()];
         if(!_loc3_)
         {
            addr68:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr73:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _MasteryChallengeCompletedMiniLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mastery_star_grey";
               if(_loc3_ || _loc3_)
               {
               }
               addr64:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr64);
               }
            }
         }
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mastery_star_grey";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr50);
            }
            §§goto(addr47);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr47:
               _loc1_.document = this;
               §§goto(addr50);
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "mastery_star_grey";
               if(_loc3_ || _loc2_)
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
      
      private function _MasteryChallengeCompletedMiniLayer_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "mastery_star_grey";
               if(_loc2_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "mastery_star_grey";
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_BriskImageDynaLib6_i(),this._MasteryChallengeCompletedMiniLayer_BriskImageDynaLib7_i(),this._MasteryChallengeCompletedMiniLayer_BriskImageDynaLib8_i(),this._MasteryChallengeCompletedMiniLayer_BriskImageDynaLib9_i(),this._MasteryChallengeCompletedMiniLayer_BriskImageDynaLib10_i()];
         if(!(_loc2_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr74);
               }
            }
         }
         addr74:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.alpha = 0;
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mastery_star_blue";
               if(_loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         _loc1_.dynaLibName = "gui_popups_miniLayer";
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.id = "masteryStar0";
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§goto(addr73);
                  }
               }
               §§goto(addr83);
            }
            addr73:
            _loc1_.document = this;
            if(_loc2_ || Boolean(this))
            {
               addr83:
               this.masteryStar0 = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr94);
            }
            BindingManager.executeBindings(this,"masteryStar0",this.masteryStar0);
            addr94:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _MasteryChallengeCompletedMiniLayer_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.alpha = 0;
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "mastery_star_blue";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.dynaLibName = "gui_popups_miniLayer";
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               _loc1_.id = "masteryStar1";
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  addr94:
                  this.masteryStar1 = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               _loc1_.document = this;
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr94);
               }
            }
            BindingManager.executeBindings(this,"masteryStar1",this.masteryStar1);
         }
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.alpha = 0;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr44);
         }
         _loc1_.dynaBmpSourceName = "mastery_star_blue";
         if(!(_loc3_ && Boolean(this)))
         {
            addr44:
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.id = "masteryStar2";
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr108);
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr108);
               }
            }
            this.masteryStar2 = _loc1_;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr108);
         }
         addr108:
         BindingManager.executeBindings(this,"masteryStar2",this.masteryStar2);
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.alpha = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "mastery_star_blue";
               if(_loc2_)
               {
                  _loc1_.dynaLibName = "gui_popups_miniLayer";
                  if(_loc2_)
                  {
                     _loc1_.id = "masteryStar3";
                     if(_loc3_ && _loc2_)
                     {
                     }
                     addr78:
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                        addr83:
                        this.masteryStar3 = _loc1_;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr88:
                  BindingManager.executeBindings(this,"masteryStar3",this.masteryStar3);
               }
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr78);
                  }
                  §§goto(addr88);
               }
               §§goto(addr83);
            }
         }
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_BriskImageDynaLib10_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.alpha = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "mastery_star_blue";
               if(_loc2_ || _loc2_)
               {
               }
            }
            addr93:
            this.masteryStar4 = _loc1_;
            if(_loc2_)
            {
               addr98:
               BindingManager.executeBindings(this,"masteryStar4",this.masteryStar4);
            }
            §§goto(addr104);
         }
         _loc1_.dynaLibName = "gui_popups_miniLayer";
         if(_loc2_ || _loc3_)
         {
            _loc1_.id = "masteryStar4";
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr98);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            addr104:
            return _loc1_;
         }
         §§goto(addr93);
      }
      
      private function _MasteryChallengeCompletedMiniLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.maxDisplayedLines = 2;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.maxWidth = 420;
               if(_loc2_)
               {
                  _loc1_.styleName = "infoLabel";
                  if(_loc3_)
                  {
                  }
               }
               addr56:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr89);
                  }
               }
            }
            §§goto(addr78);
         }
         _loc1_.id = "flavourLabel";
         if(_loc2_)
         {
            §§goto(addr56);
         }
         addr78:
         this.flavourLabel = _loc1_;
         if(_loc2_)
         {
            BindingManager.executeBindings(this,"flavourLabel",this.flavourLabel);
         }
         addr89:
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            addr58:
            _loc1_.document = this;
            §§goto(addr61);
         }
         _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_Group4_c(),this._MasteryChallengeCompletedMiniLayer_VGroup2_c()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr61:
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _MasteryChallengeCompletedMiniLayer_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_BriskImageDynaLib11_c()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_BriskImageDynaLib11_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.top = -6;
            if(_loc3_)
            {
            }
            §§goto(addr76);
         }
         _loc1_.left = -3;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "postit_blue_slim";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr76);
            }
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.top = 17;
               if(_loc3_)
               {
               }
            }
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_Group5_c(),this._MasteryChallengeCompletedMiniLayer_HGroup8_c()];
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_HGroup6_c(),this._MasteryChallengeCompletedMiniLayer_HGroup7_c()];
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_HGroup6_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.height = 20;
               if(_loc3_)
               {
               }
            }
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_BlueBarComponent2_c()];
               if(_loc3_)
               {
               }
               §§goto(addr69);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr69:
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_BlueBarComponent2_c() : BlueBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.width = 430;
               if(_loc2_)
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
      
      private function _MasteryChallengeCompletedMiniLayer_HGroup7_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 20;
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_LocaLabel3_i()];
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr79);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         addr79:
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.styleName = "InfoBarStyle";
               if(_loc3_ && _loc3_)
               {
               }
               addr46:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               this.rewardsHeadTextLabel = _loc1_;
               if(_loc2_)
               {
                  BindingManager.executeBindings(this,"rewardsHeadTextLabel",this.rewardsHeadTextLabel);
               }
            }
            _loc1_.id = "rewardsHeadTextLabel";
            if(_loc2_)
            {
            }
            §§goto(addr46);
         }
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_HGroup8_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_Group6_c(),this._MasteryChallengeCompletedMiniLayer_VGroup3_c(),this._MasteryChallengeCompletedMiniLayer_Group7_c()];
            if(!_loc2_)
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
      
      private function _MasteryChallengeCompletedMiniLayer_Group6_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_BriskImageDynaLib12_c()];
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr51);
            }
         }
         _loc1_.document = this;
         addr51:
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_BriskImageDynaLib12_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaBmpSourceName = "quest_bubble_icon_trophy";
            if(_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.top = -5;
                  if(_loc2_)
                  {
                  }
               }
               addr69:
               _loc1_.document = this;
            }
            §§goto(addr72);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr69);
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.mxmlContent = [this._MasteryChallengeCompletedMiniLayer_List1_i()];
               if(_loc3_ && Boolean(this))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         addr78:
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.itemRenderer = this._MasteryChallengeCompletedMiniLayer_ClassFactory1_c();
               if(_loc2_)
               {
               }
               addr100:
               BindingManager.executeBindings(this,"rewardList",this.rewardList);
               §§goto(addr106);
            }
            _loc1_.mouseEnabled = false;
            if(!_loc3_)
            {
               _loc1_.mouseChildren = false;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.setStyle("skinClass",ImprovementEfficiencyListSkin);
                  if(_loc2_)
                  {
                  }
                  addr73:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr106);
                  }
               }
               §§goto(addr90);
            }
            §§goto(addr100);
         }
         _loc1_.id = "rewardList";
         if(!_loc3_)
         {
            §§goto(addr73);
         }
         addr90:
         this.rewardList = _loc1_;
         if(_loc3_ && Boolean(_loc1_))
         {
         }
         addr106:
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_)
         {
            _loc1_.generator = MasteryRewardMinilayerItemRenderer;
         }
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_Group7_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 20;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _MasteryChallengeCompletedMiniLayer_BriskImageDynaLib13_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_bubble_icon_trophy";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(_loc3_)
               {
                  _loc1_.left = 9;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr74);
               }
               addr57:
               _loc1_.id = "rewardTrophy";
               if(_loc2_)
               {
               }
               §§goto(addr74);
            }
            addr69:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr74:
                  _loc1_.document = this;
                  if(!_loc2_)
                  {
                     addr79:
                     this.rewardTrophy = _loc1_;
                     if(!_loc2_)
                     {
                        addr84:
                        BindingManager.executeBindings(this,"rewardTrophy",this.rewardTrophy);
                     }
                  }
                  return _loc1_;
               }
               §§goto(addr84);
            }
            §§goto(addr79);
         }
         _loc1_.top = -66;
         if(_loc3_)
         {
            §§goto(addr57);
         }
         §§goto(addr69);
      }
      
      public function ___MasteryChallengeCompletedMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourLabel() : LocaLabel
      {
         return this._949820541flavourLabel;
      }
      
      public function set flavourLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._949820541flavourLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._949820541flavourLabel = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourLabel",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerTextLabel() : LocaLabel
      {
         return this._1105049158headerTextLabel;
      }
      
      public function set headerTextLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1105049158headerTextLabel;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerTextLabel",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._1105049158headerTextLabel = param1;
         if(!(_loc3_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  §§goto(addr65);
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar0() : BriskImageDynaLib
      {
         return this._85291001masteryStar0;
      }
      
      public function set masteryStar0(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._85291001masteryStar0;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._85291001masteryStar0 = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar0",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar1() : BriskImageDynaLib
      {
         return this._85291000masteryStar1;
      }
      
      public function set masteryStar1(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._85291000masteryStar1;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar1",_loc2_,param1));
            }
            §§goto(addr50);
         }
         this._85291000masteryStar1 = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr50:
            return;
         }
         §§goto(addr42);
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar2() : BriskImageDynaLib
      {
         return this._85290999masteryStar2;
      }
      
      public function set masteryStar2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._85290999masteryStar2;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this._85290999masteryStar2 = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && _loc3_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar2",_loc2_,param1));
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar3() : BriskImageDynaLib
      {
         return this._85290998masteryStar3;
      }
      
      public function set masteryStar3(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._85290998masteryStar3;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._85290998masteryStar3 = param1;
                  if(_loc3_)
                  {
                  }
                  addr43:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar3",_loc2_,param1));
               }
            }
            §§goto(addr51);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr43);
            }
         }
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryStar4() : BriskImageDynaLib
      {
         return this._85290997masteryStar4;
      }
      
      public function set masteryStar4(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._85290997masteryStar4;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._85290997masteryStar4 = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryStar4",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardList() : List
      {
         return this._1690977389rewardList;
      }
      
      public function set rewardList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1690977389rewardList;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr68);
         }
         this._1690977389rewardList = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardList",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardTrophy() : BriskImageDynaLib
      {
         return this._1768858175rewardTrophy;
      }
      
      public function set rewardTrophy(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1768858175rewardTrophy;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardTrophy",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._1768858175rewardTrophy = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr73:
            return;
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardsHeadTextLabel() : LocaLabel
      {
         return this._1804648195rewardsHeadTextLabel;
      }
      
      public function set rewardsHeadTextLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1804648195rewardsHeadTextLabel;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1804648195rewardsHeadTextLabel = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardsHeadTextLabel",_loc2_,param1));
            }
         }
         addr68:
      }
   }
}

