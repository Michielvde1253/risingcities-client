package net.bigpoint.cityrama.view.rewardLayer.ui
{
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
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.rewards.vo.RewardDataVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.common.components.RewardItemRenderer;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.rewardLayer.ui.skins.RewardLayerBigListSkin;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class RewardLayerPopup extends PaperPopupWindow implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         _skinParts = {
            "moveArea":false,
            "closeButton":false,
            "controlBarGroup":false,
            "contentGroup":false,
            "backButton":false,
            "tabBar":false,
            "sideMenu":false,
            "titleDisplay":false
         };
      }
      
      private var _800887486flavourText:LocaLabel;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _1177280081itemList:List;
      
      private var _1641788370okButton:MultistateButton;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _rewardData:RewardDataVo;
      
      private var _isDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function RewardLayerPopup()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc4_ && _loc2_))
         {
            §§push(null);
            if(!(_loc4_ && _loc2_))
            {
               §§pop().§§slot[3] = §§pop();
               addr99:
               if(!(_loc4_ && _loc2_))
               {
                  §§push(§§newactivation());
                  if(!(_loc4_ && _loc1_))
                  {
                     §§push(null);
                  }
               }
               mx_internal::_document = this;
               if(!_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§pop().§§slot[1] = this._RewardLayerPopup_bindingsSetup();
                     if(!_loc4_)
                     {
                        addr117:
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           §§pop().§§slot[2] = [];
                           if(_loc3_)
                           {
                              §§push(§§newactivation());
                              if(_loc3_)
                              {
                              }
                              addr146:
                              §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_rewardLayer_ui_RewardLayerPopupWatcherSetupUtil");
                              if(!(_loc4_ && _loc1_))
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    §§pop().§§slot[5]["init"](null);
                                    if(!_loc4_)
                                    {
                                       addr185:
                                       _watcherSetupUtil.setup(this,function(param1:String):*
                                       {
                                          return target[param1];
                                       },function(param1:String):*
                                       {
                                          return RewardLayerPopup[param1];
                                       },bindings,watchers);
                                       if(_loc3_ || _loc2_)
                                       {
                                          mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                          if(_loc3_)
                                          {
                                             addr218:
                                             mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                             if(_loc3_ || Boolean(this))
                                             {
                                                this.showBackButton = false;
                                                if(_loc4_ && _loc3_)
                                                {
                                                }
                                             }
                                             this.width = 785;
                                             if(!_loc4_)
                                             {
                                                addr255:
                                                this.height = 430;
                                                if(!(_loc4_ && _loc1_))
                                                {
                                                   this.visible = false;
                                                   if(_loc3_)
                                                   {
                                                   }
                                                   addr275:
                                                   this.mxmlContentFactory = new DeferredInstanceFromFunction(this._RewardLayerPopup_Array1_c);
                                                   if(_loc3_)
                                                   {
                                                   }
                                                }
                                             }
                                          }
                                       }
                                    }
                                    addr270:
                                    this.styleName = "rewardFirst";
                                    if(_loc3_)
                                    {
                                       §§goto(addr275);
                                    }
                                 }
                              }
                              loop0:
                              while(true)
                              {
                                 §§push(§§newactivation());
                                 loop1:
                                 while(true)
                                 {
                                    §§push(§§pop().§§slot[4]);
                                    loop2:
                                    while(true)
                                    {
                                       §§push(§§newactivation());
                                       while(§§pop() < §§pop().§§slot[1].length)
                                       {
                                          Binding(bindings[i]).execute();
                                          if(_loc4_ && _loc1_)
                                          {
                                             break;
                                          }
                                          §§push(§§newactivation());
                                          if(!_loc4_)
                                          {
                                             §§push(§§pop().§§slot[4]);
                                             if(!_loc4_)
                                             {
                                                §§push(uint(§§pop() + 1));
                                                if(_loc4_)
                                                {
                                                   continue loop2;
                                                }
                                             }
                                             §§push(§§newactivation());
                                             if(!_loc4_)
                                             {
                                                §§pop().§§slot[4] = §§pop();
                                                if(_loc4_ && _loc2_)
                                                {
                                                   break;
                                                }
                                                continue loop0;
                                             }
                                             continue;
                                          }
                                          continue loop1;
                                       }
                                       return;
                                    }
                                 }
                              }
                           }
                           addr143:
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                              §§goto(addr146);
                           }
                        }
                     }
                  }
                  addr284:
                  §§pop().§§slot[4] = 0;
                  §§goto(addr146);
               }
               §§goto(addr284);
               §§push(§§newactivation());
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc4_ && Boolean(this)))
            {
               this.mx_internal::_bindings = [];
               if(_loc3_ || Boolean(this))
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_ || Boolean(this))
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!_loc4_)
                        {
                           super();
                           if(_loc3_ || _loc3_)
                           {
                              §§goto(addr99);
                           }
                           §§goto(addr275);
                        }
                        §§goto(addr218);
                     }
                     §§goto(addr255);
                  }
                  §§goto(addr117);
               }
               §§goto(addr270);
            }
            §§goto(addr143);
         }
         §§pop().§§slot[3] = this;
         if(!(_loc4_ && _loc3_))
         {
            if(_watcherSetupUtil == null)
            {
               if(_loc4_)
               {
               }
               §§goto(addr218);
            }
            §§goto(addr185);
         }
         §§goto(addr143);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            RewardLayerPopup._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && Boolean(param1)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr48);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr48:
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
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.commitProperties();
            if(_loc2_)
            {
               §§push(Boolean(this._rewardData));
               if(!_loc1_)
               {
                  if(§§pop())
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr52);
               }
               §§pop();
               if(!(_loc1_ && _loc2_))
               {
                  §§push(this._isDirty);
                  if(_loc2_ || _loc1_)
                  {
                     §§push(§§pop());
                  }
                  §§goto(addr52);
               }
               §§goto(addr140);
            }
            this.itemList.dataProvider = this._rewardData.receivedItems;
            if(!_loc1_)
            {
               §§goto(addr131);
            }
         }
         this.visible = true;
         addr52:
         if(§§pop())
         {
            if(_loc2_ || Boolean(this))
            {
               this._isDirty = false;
               if(_loc2_)
               {
                  this.styleName = this._rewardData.styleName;
                  if(_loc2_ || _loc1_)
                  {
                     this.title = this._rewardData.title;
                     addr131:
                     if(!_loc1_)
                     {
                        addr140:
                        §§push(this.okButton);
                        if(!(_loc1_ && _loc2_))
                        {
                           §§push(this._rewardData);
                           if(_loc2_)
                           {
                              §§push(§§pop().buttonText);
                              if(!_loc1_)
                              {
                                 §§pop().label = §§pop();
                                 if(!_loc1_)
                                 {
                                    this.flavourText.text = this._rewardData.flavourText;
                                    if(_loc1_ && _loc1_)
                                    {
                                    }
                                 }
                              }
                              addr150:
                              §§pop().toolTip = §§pop();
                              if(_loc2_ || _loc1_)
                              {
                              }
                           }
                           addr149:
                           §§goto(addr150);
                           §§push(§§pop().buttonTooltip);
                        }
                        §§goto(addr149);
                        §§push(this._rewardData);
                     }
                     §§push(this.okButton);
                     if(_loc2_ || Boolean(this))
                     {
                        §§goto(addr140);
                     }
                     addr160:
                     §§pop().enabled = true;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr160);
               §§push(this.okButton);
            }
         }
      }
      
      public function set data(param1:RewardDataVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            if(!RandomUtilities.isEqual(param1,this._rewardData))
            {
               if(!(_loc3_ && _loc2_))
               {
                  this._isDirty = true;
                  if(_loc2_ || _loc3_)
                  {
                     this._rewardData = param1;
                     if(_loc3_)
                     {
                     }
                  }
               }
               invalidateProperties();
            }
         }
      }
      
      private function _RewardLayerPopup_Array1_c() : Array
      {
         return [this._RewardLayerPopup_BriskImageDynaLib1_i(),this._RewardLayerPopup_VGroup1_c()];
      }
      
      private function _RewardLayerPopup_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaBmpSourceName = "quest_bubble_icon_trophy";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               addr98:
               BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
               §§goto(addr104);
            }
            _loc1_.left = -25;
            if(!_loc3_)
            {
               _loc1_.top = -35;
               if(!_loc3_)
               {
                  _loc1_.id = "infoIcon";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc2_ || Boolean(this))
                           {
                           }
                           addr104:
                           return _loc1_;
                        }
                     }
                  }
               }
            }
            §§goto(addr98);
         }
         this.infoIcon = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr98);
      }
      
      private function _RewardLayerPopup_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.top = 35;
            if(_loc3_)
            {
               _loc1_.gap = 0;
               if(_loc3_)
               {
               }
            }
            _loc1_.verticalAlign = "top";
            if(_loc3_)
            {
            }
            addr100:
            _loc1_.document = this;
            §§goto(addr103);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._RewardLayerPopup_LocaLabel1_i(),this._RewardLayerPopup_Group1_c(),this._RewardLayerPopup_MultistateButton1_i()];
                  if(_loc3_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            addr103:
            return _loc1_;
         }
         §§goto(addr100);
      }
      
      private function _RewardLayerPopup_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.maxHeight = 35;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.maxWidth = 660;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.styleName = "flavorText";
                  if(!_loc3_)
                  {
                     _loc1_.text = "dev";
                     if(!_loc3_)
                     {
                        _loc1_.verticalCenter = 0;
                        if(_loc2_)
                        {
                           _loc1_.horizontalCenter = 0;
                           if(_loc3_)
                           {
                           }
                        }
                        _loc1_.percentWidth = 100;
                        if(!(_loc3_ && Boolean(this)))
                        {
                           _loc1_.height = 35;
                           if(_loc3_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
                  _loc1_.id = "flavourText";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr119);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr119);
               }
               §§goto(addr108);
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               addr108:
               this.flavourText = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr119);
            }
         }
         BindingManager.executeBindings(this,"flavourText",this.flavourText);
         addr119:
         return _loc1_;
      }
      
      private function _RewardLayerPopup_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.height = 280;
               if(_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr75);
               }
            }
            _loc1_.mxmlContent = [this._RewardLayerPopup_StickyNoteComponent1_c(),this._RewardLayerPopup_List1_i(),this._RewardLayerPopup_UiInfolayerAlignmentLine1_i()];
            addr57:
            if(!_loc2_)
            {
               §§goto(addr75);
            }
            §§goto(addr85);
         }
         _loc1_.verticalCenter = 0;
         if(!_loc2_)
         {
            §§goto(addr57);
         }
         addr75:
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               addr85:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _RewardLayerPopup_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "blue";
            if(_loc3_)
            {
               _loc1_.width = 700;
               if(!_loc2_)
               {
                  _loc1_.height = 280;
                  if(_loc3_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_)
                     {
                        _loc1_.verticalCenter = 0;
                        if(_loc2_)
                        {
                        }
                     }
                     addr77:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
                  _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._RewardLayerPopup_Array4_c);
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§goto(addr77);
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _RewardLayerPopup_Array4_c() : Array
      {
         return [this._RewardLayerPopup_HGroup1_c()];
      }
      
      private function _RewardLayerPopup_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.gap = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.percentWidth = 100;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr109);
                  }
               }
               _loc1_.mxmlContent = [this._RewardLayerPopup_BriskImageDynaLib2_c(),this._RewardLayerPopup_BriskImageDynaLib3_c(),this._RewardLayerPopup_BriskImageDynaLib4_c()];
               addr81:
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr109);
            }
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr109);
            }
            _loc1_.verticalCenter = -27;
            if(_loc2_)
            {
               §§goto(addr81);
            }
            §§goto(addr109);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr109);
            }
         }
         addr109:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _RewardLayerPopup_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaBmpSourceName = "frame_blue";
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         _loc1_.dynaLibName = "gui_popups_rewardLayer";
         if(!_loc3_)
         {
            addr41:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr46:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr46);
      }
      
      private function _RewardLayerPopup_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaBmpSourceName = "frame_blue";
            if(_loc2_)
            {
               _loc1_.dynaLibName = "gui_popups_rewardLayer";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _RewardLayerPopup_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaBmpSourceName = "frame_blue";
            if(_loc2_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.dynaLibName = "gui_popups_rewardLayer";
         if(_loc2_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr63);
               }
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _RewardLayerPopup_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.itemRenderer = this._RewardLayerPopup_ClassFactory1_c();
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr73);
            }
            _loc1_.width = 740;
            if(!_loc2_)
            {
               _loc1_.visible = true;
               if(_loc3_ || _loc2_)
               {
                  addr73:
                  _loc1_.setStyle("skinClass",RewardLayerBigListSkin);
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr99);
               }
            }
            §§goto(addr126);
         }
         _loc1_.id = "itemList";
         if(_loc3_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr99:
                  _loc1_.document = this;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     addr116:
                     this.itemList = _loc1_;
                     if(_loc3_ || _loc3_)
                     {
                        addr126:
                        BindingManager.executeBindings(this,"itemList",this.itemList);
                     }
                  }
                  return _loc1_;
               }
               §§goto(addr73);
            }
         }
         §§goto(addr116);
      }
      
      private function _RewardLayerPopup_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_)
         {
            _loc1_.generator = RewardItemRenderer;
         }
         return _loc1_;
      }
      
      private function _RewardLayerPopup_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc2_)
         {
            _loc1_.left = 0;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.top = 70;
               if(!_loc3_)
               {
                  _loc1_.right = 0;
                  if(!_loc3_)
                  {
                     _loc1_.lineId = 0;
                     if(_loc2_)
                     {
                     }
                     addr56:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           addr73:
                           _loc1_.document = this;
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                     }
                     this.uiInfolayerAlignmentLine = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
               }
               return _loc1_;
            }
         }
         _loc1_.id = "uiInfolayerAlignmentLine";
         if(_loc2_)
         {
            §§goto(addr56);
         }
         §§goto(addr73);
      }
      
      private function _RewardLayerPopup_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "confirm";
            if(_loc2_ || _loc2_)
            {
               _loc1_.showSparkle = true;
               if(!_loc3_)
               {
                  _loc1_.width = 207;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.id = "okButton";
                        if(!(_loc3_ && _loc3_))
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_ || _loc2_)
                              {
                              }
                           }
                        }
                        addr103:
                        this.okButton = _loc1_;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr103);
                  }
               }
            }
            BindingManager.executeBindings(this,"okButton",this.okButton);
         }
         return _loc1_;
      }
      
      private function _RewardLayerPopup_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!_loc3_)
            {
               §§push(§§newactivation());
               if(_loc2_ || _loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_)
                  {
                     §§pop()[0] = new Binding(this,function():uint
                     {
                        return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
                     },null,"uiInfolayerAlignmentLine.alignment");
                  }
                  §§goto(addr53);
               }
            }
            §§push(§§newactivation());
         }
         addr53:
         §§pop().§§slot[1];
         return §§pop();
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
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._800887486flavourText = param1;
         if(!(_loc3_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  §§goto(addr65);
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoIcon() : BriskImageDynaLib
      {
         return this._177606215infoIcon;
      }
      
      public function set infoIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._177606215infoIcon;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._177606215infoIcon = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr53);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemList() : List
      {
         return this._1177280081itemList;
      }
      
      public function set itemList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1177280081itemList;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1177280081itemList = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemList",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get okButton() : MultistateButton
      {
         return this._1641788370okButton;
      }
      
      public function set okButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1641788370okButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1641788370okButton = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"okButton",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine() : UiInfolayerAlignmentLine
      {
         return this._1218573432uiInfolayerAlignmentLine;
      }
      
      public function set uiInfolayerAlignmentLine(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1218573432uiInfolayerAlignmentLine;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
            }
         }
      }
   }
}

