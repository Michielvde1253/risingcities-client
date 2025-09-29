package net.bigpoint.cityrama.view.miniLayer.ui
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
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.constants.ServerProfessionalConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.miniLayer.vo.EmergencyRehireProfessionalMiniLayerVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicPlusButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PriceComponent;
   import net.bigpoint.cityrama.view.common.components.StatsProgressbar;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.common.skins.DynamicPlusButtonSkin;
   import net.bigpoint.cityrama.view.emergencyBook.ui.components.SideSpecialistSlotComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class EmergencyRehireProfessionalMiniLayer extends MiniLayerWindow implements IBindingClient
   {
      public static const EP:String = "EP";
      
      public static const DEXTRO:String = "DEXTRO";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         EP = "EP";
         if(!_loc2_)
         {
            DEXTRO = "DEXTRO";
            if(_loc1_)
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
         }
      }
      
      private var _1016580566attributeOne:StatsProgressbar;
      
      private var _1971893150attributeThree:StatsProgressbar;
      
      private var _1016575472attributeTwo:StatsProgressbar;
      
      private var _1935219026bluePaper:BriskImageDynaLib;
      
      private var _94849606costs:PriceComponent;
      
      private var _443494924dextroButton:DynamicPlusButton;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _1221270899header:LocaLabel;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _1002918665profSlot:SideSpecialistSlotComponent;
      
      private var _778037831rehireButton:MultistateButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:EmergencyRehireProfessionalMiniLayerVo;
      
      private var _dirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function EmergencyRehireProfessionalMiniLayer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc4_)
         {
            §§push(null);
            if(_loc3_ || _loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                  }
                  addr108:
                  §§pop().§§slot[3] = this;
                  if(!(_loc4_ && _loc1_))
                  {
                     if(_watcherSetupUtil == null)
                     {
                        if(!_loc4_)
                        {
                           addr123:
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                              addr126:
                              §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_miniLayer_ui_EmergencyRehireProfessionalMiniLayerWatcherSetupUtil");
                              if(!_loc4_)
                              {
                                 addr133:
                                 §§push(§§newactivation());
                                 if(_loc3_ || _loc3_)
                                 {
                                 }
                                 addr256:
                                 §§pop().§§slot[4] = 0;
                              }
                              addr188:
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 addr210:
                                 this.width = 540;
                                 if(_loc4_)
                                 {
                                 }
                              }
                              addr215:
                              this.height = 313;
                              if(!(_loc4_ && _loc1_))
                              {
                                 addr225:
                                 this.showAttentionSign = true;
                                 if(_loc3_ || _loc2_)
                                 {
                                    this.mxmlContentFactory = new DeferredInstanceFromFunction(this._EmergencyRehireProfessionalMiniLayer_Array1_c);
                                    if(_loc4_)
                                    {
                                    }
                                 }
                              }
                              §§goto(addr256);
                              §§push(§§newactivation());
                           }
                           §§pop().§§slot[5]["init"](null);
                           if(_loc4_)
                           {
                           }
                           §§goto(addr188);
                        }
                        addr259:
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
                                    if(!(_loc3_ || _loc1_))
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(_loc3_)
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       if(_loc3_ || _loc1_)
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(!_loc3_)
                                          {
                                             continue loop2;
                                          }
                                       }
                                       §§push(§§newactivation());
                                       if(!(_loc4_ && _loc2_))
                                       {
                                          §§pop().§§slot[4] = §§pop();
                                          if(_loc4_)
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
                  }
                  _watcherSetupUtil.setup(this,function(param1:String):*
                  {
                     return target[param1];
                  },function(param1:String):*
                  {
                     return EmergencyRehireProfessionalMiniLayer[param1];
                  },bindings,watchers);
                  if(_loc3_)
                  {
                     mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                     if(!_loc4_)
                     {
                        §§goto(addr188);
                     }
                     §§goto(addr225);
                  }
               }
               addr243:
               this.addEventListener("creationComplete",this.___EmergencyRehireProfessionalMiniLayer_MiniLayerWindow1_creationComplete);
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr188);
               }
               §§goto(addr259);
            }
            addr36:
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
               }
               §§goto(addr210);
            }
            this.mx_internal::_watchers = [];
            if(!_loc4_)
            {
               this.mx_internal::_bindingsByDestination = {};
               if(!_loc4_)
               {
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(_loc3_ || _loc3_)
                  {
                     super();
                     if(_loc3_)
                     {
                     }
                     §§goto(addr243);
                  }
                  §§goto(addr123);
               }
               mx_internal::_document = this;
               if(_loc3_ || Boolean(this))
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§pop().§§slot[1] = this._EmergencyRehireProfessionalMiniLayer_bindingsSetup();
                     if(!_loc4_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           §§pop().§§slot[2] = [];
                           if(!(_loc4_ && _loc1_))
                           {
                              §§push(§§newactivation());
                              if(!_loc4_)
                              {
                                 §§goto(addr108);
                              }
                           }
                           §§goto(addr215);
                        }
                        §§goto(addr256);
                     }
                     §§goto(addr108);
                  }
                  §§goto(addr126);
               }
               §§goto(addr259);
            }
            §§goto(addr133);
         }
         §§goto(addr36);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            EmergencyRehireProfessionalMiniLayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr44);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_ || Boolean(this))
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr44:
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
      
      public function setData(param1:EmergencyRehireProfessionalMiniLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(_loc3_ || Boolean(this))
               {
                  this._dirty = true;
                  if(_loc2_)
                  {
                  }
               }
               addr51:
               this.invalidateProperties();
            }
            §§goto(addr53);
         }
         this._data = param1;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr51);
         }
         addr53:
      }
      
      private function handleOkClick(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            dispatchEvent(new Event(EP));
         }
      }
      
      private function handleDextroClick(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            dispatchEvent(new Event(DEXTRO));
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.commitProperties();
            if(!(_loc1_ && _loc2_))
            {
               §§push(this._dirty);
               if(_loc2_)
               {
                  §§push(§§pop());
                  if(!(_loc1_ && _loc2_))
                  {
                     if(§§pop())
                     {
                        if(_loc1_ && _loc2_)
                        {
                        }
                        addr210:
                        if(!§§pop())
                        {
                           if(!_loc1_)
                           {
                              addr215:
                              this.rehireButton.enabled = false;
                              addr213:
                              if(_loc1_)
                              {
                              }
                           }
                           §§goto(addr274);
                        }
                        §§goto(addr219);
                     }
                  }
                  §§pop();
                  if(_loc2_)
                  {
                  }
                  addr143:
                  this.infoLabel.text = StringUtil.substitute(this._data.instantFinishText,this._data.instantDextroCosts);
                  if(_loc2_ || _loc2_)
                  {
                     addr161:
                     §§push(this._data);
                     if(_loc2_ || _loc2_)
                     {
                        addr170:
                        §§push(§§pop().hasEnoughDextro);
                        if(!(_loc1_ && _loc1_))
                        {
                           if(!§§pop())
                           {
                              if(!_loc1_)
                              {
                                 addr181:
                                 §§push(this.dextroButton);
                                 if(!(_loc1_ && _loc1_))
                                 {
                                    §§pop().showPlus = true;
                                    if(!(_loc1_ && Boolean(this)))
                                    {
                                       addr199:
                                       §§push(this.dextroButton);
                                    }
                                    addr219:
                                    §§push(this.costs);
                                    if(_loc2_)
                                    {
                                       §§pop().affordable = this._data.hasEnoughEp;
                                       if(_loc2_ || Boolean(this))
                                       {
                                          addr234:
                                          §§push(this.costs);
                                       }
                                       §§goto(addr274);
                                    }
                                    §§pop().priceLabel = LocaUtils.getThousendSeperatedNumber(this._data.epCosts);
                                    if(!_loc1_)
                                    {
                                       §§push(this.profSlot);
                                       if(_loc2_ || _loc2_)
                                       {
                                          §§pop().data = this._data.professionalSlotVo;
                                          if(!_loc1_)
                                          {
                                             §§push(this.profSlot);
                                          }
                                       }
                                       §§pop().enableNameDisplay(false);
                                       if(_loc1_)
                                       {
                                       }
                                       §§goto(addr274);
                                    }
                                    this.updateAttributeProgressBars();
                                    §§goto(addr274);
                                 }
                                 §§pop().toolTip = this._data.instantFinishToolTipBad;
                                 if(_loc1_)
                                 {
                                 }
                              }
                              §§goto(addr213);
                           }
                        }
                     }
                     §§goto(addr210);
                     §§push(§§pop().hasEnoughEp);
                  }
                  §§goto(addr234);
               }
               §§goto(addr75);
            }
            §§goto(addr161);
            §§push(this._data);
         }
         §§push(this._data);
         if(_loc2_ || Boolean(this))
         {
            §§push(§§pop() == null);
            if(_loc2_ || _loc1_)
            {
               §§push(!§§pop());
               if(_loc1_)
               {
               }
               §§goto(addr210);
            }
            addr75:
            if(§§pop())
            {
               if(!_loc1_)
               {
                  this._dirty = false;
                  if(_loc2_)
                  {
                     this.title = this._data.title;
                     if(_loc2_ || _loc2_)
                     {
                        this.header.text = this._data.header;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr210);
                     }
                     §§goto(addr199);
                  }
                  §§goto(addr181);
               }
               this.flavourText.text = this._data.flavourText;
               if(!(_loc1_ && _loc1_))
               {
                  §§push(this.rehireButton);
                  if(_loc2_ || _loc2_)
                  {
                     §§pop().label = this._data.buttonText;
                     if(_loc1_ && _loc1_)
                     {
                     }
                     §§goto(addr161);
                  }
                  §§goto(addr215);
               }
               §§goto(addr143);
            }
            addr274:
            return;
         }
         §§goto(addr170);
      }
      
      private function updateAttributeProgressBars() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this.attributeOne);
            if(!_loc1_)
            {
               §§pop().styleName = ServerProfessionalConstants.ATTRIBUTE_EFFICIENCY;
               if(_loc2_)
               {
                  §§push(this.attributeOne);
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr48:
                  §§push(§§pop().plusButton);
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(false);
                     if(!_loc1_)
                     {
                        §§pop().includeInLayout = §§pop();
                        addr125:
                        if(_loc2_ || _loc2_)
                        {
                           §§push(this.attributeTwo);
                           if(_loc2_ || _loc2_)
                           {
                              §§pop().styleName = ServerProfessionalConstants.ATTRIBUTE_LUCK;
                              if(_loc2_ || _loc2_)
                              {
                                 §§push(this.attributeTwo);
                                 if(_loc1_)
                                 {
                                 }
                                 addr106:
                                 §§push(§§pop().plusButton);
                                 if(_loc2_)
                                 {
                                 }
                                 addr166:
                                 §§pop().includeInLayout = false;
                                 addr165:
                              }
                              §§goto(addr167);
                           }
                           §§pop().progressbar.percentWidth = this._data.luckProgress;
                           if(_loc2_)
                           {
                           }
                           addr162:
                           §§goto(addr165);
                           §§push(this.attributeThree.plusButton);
                        }
                        §§push(this.attributeThree);
                        if(_loc2_ || _loc1_)
                        {
                           §§pop().styleName = ServerProfessionalConstants.ATTRIBUTE_PERCEPTION;
                           if(!(_loc1_ && _loc2_))
                           {
                              §§push(this.attributeThree);
                              if(_loc2_)
                              {
                                 §§pop().progressbar.percentWidth = this._data.perceptionProgress;
                                 if(!_loc1_)
                                 {
                                    §§goto(addr162);
                                 }
                              }
                           }
                           addr167:
                           return;
                        }
                        §§goto(addr162);
                     }
                     addr117:
                     §§pop().includeInLayout = §§pop();
                     if(_loc2_ || Boolean(this))
                     {
                        §§goto(addr125);
                     }
                     §§goto(addr162);
                  }
                  §§push(false);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§goto(addr117);
                  }
                  §§goto(addr166);
               }
               §§goto(addr106);
               §§push(this.attributeTwo);
            }
            §§pop().progressbar.percentWidth = this._data.efficencyProgress;
            if(_loc1_)
            {
            }
            §§goto(addr125);
         }
         §§goto(addr48);
         §§push(this.attributeOne);
      }
      
      protected function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.rehireButton.addEventListener(MouseEvent.CLICK,this.handleOkClick);
            if(_loc2_)
            {
               this.dextroButton.addEventListener(MouseEvent.CLICK,this.handleDextroClick);
            }
         }
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_Array1_c() : Array
      {
         return [this._EmergencyRehireProfessionalMiniLayer_Group1_c(),this._EmergencyRehireProfessionalMiniLayer_Group5_c()];
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr61);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._EmergencyRehireProfessionalMiniLayer_HGroup1_c()];
            if(_loc3_)
            {
               §§goto(addr61);
            }
            §§goto(addr66);
         }
         addr61:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr66:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.left = 12;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               addr63:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.mxmlContent = [this._EmergencyRehireProfessionalMiniLayer_Group2_c(),this._EmergencyRehireProfessionalMiniLayer_VGroup3_c()];
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr63);
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 50;
            if(_loc2_)
            {
               _loc1_.left = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            _loc1_.mxmlContent = [this._EmergencyRehireProfessionalMiniLayer_BriskImageDynaLib1_i(),this._EmergencyRehireProfessionalMiniLayer_VGroup1_c()];
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "postit_blue_small";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.left = 5;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr67);
            }
            _loc1_.document = this;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr114);
            }
            §§goto(addr119);
         }
         _loc1_.top = -15;
         if(_loc3_ || Boolean(this))
         {
            addr67:
            _loc1_.width = 204;
            if(!_loc2_)
            {
               _loc1_.height = 251;
               if(_loc3_ || _loc2_)
               {
                  addr82:
                  _loc1_.id = "bluePaper";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  addr119:
                  BindingManager.executeBindings(this,"bluePaper",this.bluePaper);
               }
               addr114:
               this.bluePaper = _loc1_;
               if(!_loc2_)
               {
                  §§goto(addr119);
               }
            }
            return _loc1_;
         }
         §§goto(addr82);
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr86);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.top = 35;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._EmergencyRehireProfessionalMiniLayer_SideSpecialistSlotComponent1_i(),this._EmergencyRehireProfessionalMiniLayer_VGroup2_c()];
               if(_loc2_ && _loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr86:
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_SideSpecialistSlotComponent1_i() : SideSpecialistSlotComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SideSpecialistSlotComponent = new SideSpecialistSlotComponent();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               addr73:
               BindingManager.executeBindings(this,"profSlot",this.profSlot);
               §§goto(addr79);
            }
            addr58:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               addr79:
               return _loc1_;
            }
            this.profSlot = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr73);
         }
         _loc1_.id = "profSlot";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr58);
         }
         §§goto(addr73);
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.gap = -1;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.paddingLeft = 15;
                     if(!_loc3_)
                     {
                        _loc1_.paddingRight = 30;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                     addr109:
                     _loc1_.document = this;
                  }
                  _loc1_.top = -15;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.mxmlContent = [this._EmergencyRehireProfessionalMiniLayer_StatsProgressbar1_i(),this._EmergencyRehireProfessionalMiniLayer_StatsProgressbar2_i(),this._EmergencyRehireProfessionalMiniLayer_StatsProgressbar3_i()];
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr109);
                  }
               }
               §§goto(addr112);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr109);
            }
         }
         addr112:
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_StatsProgressbar1_i() : StatsProgressbar
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StatsProgressbar = new StatsProgressbar();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr37);
         }
         _loc1_.enableDividerGroup = false;
         if(!_loc2_)
         {
            addr37:
            _loc1_.enablePlusClick = false;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.id = "attributeOne";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr74);
                     }
                  }
               }
            }
            this.attributeOne = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         addr74:
         BindingManager.executeBindings(this,"attributeOne",this.attributeOne);
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_StatsProgressbar2_i() : StatsProgressbar
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StatsProgressbar = new StatsProgressbar();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.enableDividerGroup = false;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.enablePlusClick = false;
                  if(!_loc3_)
                  {
                     _loc1_.id = "attributeTwo";
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr94);
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr94);
               }
            }
            this.attributeTwo = _loc1_;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr94);
         }
         BindingManager.executeBindings(this,"attributeTwo",this.attributeTwo);
         addr94:
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_StatsProgressbar3_i() : StatsProgressbar
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StatsProgressbar = new StatsProgressbar();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.enableDividerGroup = false;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.enablePlusClick = false;
                  if(_loc2_)
                  {
                  }
                  addr62:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  addr84:
                  this.attributeThree = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                     addr94:
                     BindingManager.executeBindings(this,"attributeThree",this.attributeThree);
                  }
               }
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr84);
               }
               §§goto(addr94);
            }
            return _loc1_;
         }
         _loc1_.id = "attributeThree";
         if(_loc2_ && Boolean(this))
         {
         }
         §§goto(addr62);
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 50;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.paddingTop = 50;
                  if(_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(!_loc3_)
                     {
                        _loc1_.right = 0;
                        if(_loc2_ || _loc3_)
                        {
                        }
                        addr87:
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
               §§goto(addr95);
            }
            _loc1_.mxmlContent = [this._EmergencyRehireProfessionalMiniLayer_Group3_c(),this._EmergencyRehireProfessionalMiniLayer_HGroup3_c()];
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr87);
            }
         }
         _loc1_.document = this;
         addr95:
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr58);
         }
         _loc1_.height = 124;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._EmergencyRehireProfessionalMiniLayer_StickyNoteComponent1_c(),this._EmergencyRehireProfessionalMiniLayer_VGroup4_c()];
            if(_loc3_)
            {
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr58);
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               addr64:
               _loc1_.document = this;
               §§goto(addr67);
            }
            addr49:
            _loc1_.tapeRight = true;
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               addr67:
               return _loc1_;
            }
            §§goto(addr64);
         }
         _loc1_.tapeLeft = true;
         if(!_loc2_)
         {
            §§goto(addr49);
         }
         §§goto(addr64);
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr84);
            }
            §§goto(addr51);
         }
         _loc1_.gap = 5;
         if(!(_loc3_ && Boolean(this)))
         {
            addr51:
            _loc1_.paddingTop = 20;
            if(_loc2_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._EmergencyRehireProfessionalMiniLayer_LocaLabel1_i(),this._EmergencyRehireProfessionalMiniLayer_BriskImageDynaLib2_c(),this._EmergencyRehireProfessionalMiniLayer_HGroup2_c()];
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr89);
            }
            §§goto(addr84);
         }
         addr84:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr89:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.text = "Dev: Awesome Headline";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.styleName = "residentialOutputHeader";
               if(_loc2_)
               {
               }
            }
            addr74:
            this.header = _loc1_;
            if(!_loc2_)
            {
               addr79:
               BindingManager.executeBindings(this,"header",this.header);
            }
            §§goto(addr85);
         }
         _loc1_.id = "header";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr85:
               return _loc1_;
            }
            §§goto(addr74);
         }
         §§goto(addr79);
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
            }
            §§goto(addr47);
         }
         _loc1_.dynaBmpSourceName = "head_line";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr47);
               }
            }
         }
         addr47:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               addr71:
               _loc1_.document = this;
            }
            §§goto(addr74);
         }
         _loc1_.mxmlContent = [this._EmergencyRehireProfessionalMiniLayer_PriceComponent1_i()];
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr71);
               }
            }
         }
         addr74:
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_PriceComponent1_i() : PriceComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PriceComponent = new PriceComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.id = "costs";
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr70);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         this.costs = _loc1_;
         if(!_loc2_)
         {
            addr64:
            BindingManager.executeBindings(this,"costs",this.costs);
            §§goto(addr70);
         }
         addr70:
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.width = 250;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.mxmlContent = [this._EmergencyRehireProfessionalMiniLayer_Group4_c(),this._EmergencyRehireProfessionalMiniLayer_DynamicPlusButton1_i()];
               if(_loc2_ || Boolean(this))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.mxmlContent = [this._EmergencyRehireProfessionalMiniLayer_LocaLabel2_i(),this._EmergencyRehireProfessionalMiniLayer_MultistateButton1_i()];
               if(_loc2_ && Boolean(this))
               {
               }
               addr68:
               _loc1_.document = this;
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr68);
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.styleName = "residentialProgressComment";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.text = "Dev: Kauf mich";
                  if(_loc2_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(!_loc3_)
                     {
                        _loc1_.verticalCenter = 0;
                        if(_loc2_ || _loc3_)
                        {
                           _loc1_.id = "infoLabel";
                           if(_loc2_)
                           {
                           }
                        }
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr104);
               }
            }
            §§goto(addr93);
         }
         _loc1_.document = this;
         if(_loc2_ || _loc3_)
         {
            addr93:
            this.infoLabel = _loc1_;
            if(_loc2_)
            {
               addr98:
               BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
            }
            addr104:
            return _loc1_;
         }
         §§goto(addr98);
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.label = "Dev: Starten";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.id = "rehireButton";
                        if(_loc3_)
                        {
                        }
                     }
                     addr89:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                        addr94:
                        this.rehireButton = _loc1_;
                        if(_loc3_ || Boolean(this))
                        {
                           BindingManager.executeBindings(this,"rehireButton",this.rehireButton);
                        }
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr89);
               }
            }
            §§goto(addr94);
         }
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_DynamicPlusButton1_i() : DynamicPlusButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicPlusButton = new DynamicPlusButton();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.width = 40;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.iconImageName = "btn_icon_dextro";
               if(_loc3_ && Boolean(this))
               {
               }
               _loc1_.setStyle("skinClass",DynamicPlusButtonSkin);
               addr59:
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.addEventListener("mouseOver",this.__dextroButton_mouseOver);
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr139);
               }
               _loc1_.addEventListener("mouseOut",this.__dextroButton_mouseOut);
               if(_loc2_ || _loc2_)
               {
                  _loc1_.id = "dextroButton";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr128:
                     this.dextroButton = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.document = this;
                  if(!_loc3_)
                  {
                     §§goto(addr128);
                  }
               }
               §§goto(addr139);
            }
            §§goto(addr133);
         }
         _loc1_.iconLibName = "gui_popups_schoolBook";
         if(_loc2_)
         {
            _loc1_.showSparkle = true;
            if(_loc2_ || _loc3_)
            {
               §§goto(addr59);
            }
         }
         addr133:
         BindingManager.executeBindings(this,"dextroButton",this.dextroButton);
         addr139:
         return _loc1_;
      }
      
      public function __dextroButton_mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.rehireButton.visible = false;
            if(_loc2_ || Boolean(param1))
            {
               this.infoLabel.visible = true;
            }
         }
      }
      
      public function __dextroButton_mouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.rehireButton.visible = true;
            if(!_loc3_)
            {
               this.infoLabel.visible = false;
            }
         }
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.top = -17;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.mxmlContent = [this._EmergencyRehireProfessionalMiniLayer_BriskImageDynaLib3_c(),this._EmergencyRehireProfessionalMiniLayer_LocaLabel3_i()];
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               §§goto(addr77);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr77);
            }
         }
         addr77:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "bubble_small";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.left = 0;
                  if(!_loc3_)
                  {
                     _loc1_.mouseChildren = false;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr78:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
            §§goto(addr86);
         }
         _loc1_.mouseEnabled = false;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr78);
         }
         addr86:
         return _loc1_;
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.text = "Dev: Awesome Headline";
            if(_loc3_)
            {
            }
            §§goto(addr99);
         }
         _loc1_.width = 436;
         if(_loc3_)
         {
            _loc1_.height = 34;
            if(_loc3_ || _loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr77);
            }
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr88);
         }
         _loc1_.styleName = "optionsLabel";
         if(_loc3_ || Boolean(this))
         {
            addr77:
            _loc1_.left = -10;
            if(_loc3_)
            {
               _loc1_.setStyle("textAlign","center");
               if(!_loc2_)
               {
                  addr88:
                  _loc1_.setStyle("paddingRight",10);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr99:
                     _loc1_.setStyle("paddingTop",-5);
                     if(!_loc2_)
                     {
                        _loc1_.id = "flavourText";
                        if(_loc3_)
                        {
                           addr110:
                           if(!_loc1_.document)
                           {
                              if(_loc3_ || _loc2_)
                              {
                              }
                           }
                        }
                        _loc1_.document = this;
                        if(_loc3_ || _loc3_)
                        {
                        }
                        §§goto(addr147);
                     }
                     this.flavourText = _loc1_;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr147);
               }
               §§goto(addr110);
            }
            addr147:
            BindingManager.executeBindings(this,"flavourText",this.flavourText);
            return _loc1_;
         }
         §§goto(addr88);
      }
      
      public function ___EmergencyRehireProfessionalMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      private function _EmergencyRehireProfessionalMiniLayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc3_))
         {
            §§pop().§§slot[1] = [];
            if(_loc2_)
            {
               §§push(§§newactivation());
               if(_loc2_)
               {
               }
               addr65:
               return §§pop().§§slot[1];
               addr64:
            }
            addr63:
            §§goto(addr64);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc3_ && _loc3_))
         {
            §§pop()[0] = new Binding(this,function():String
            {
               var _loc1_:* = ServerResConst.RESOURCE_EDUCATIONPOINTS;
               return _loc1_ == undefined ? null : String(_loc1_);
            },null,"costs.currencyType");
            §§goto(addr63);
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get attributeOne() : StatsProgressbar
      {
         return this._1016580566attributeOne;
      }
      
      public function set attributeOne(param1:StatsProgressbar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1016580566attributeOne;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"attributeOne",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1016580566attributeOne = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get attributeThree() : StatsProgressbar
      {
         return this._1971893150attributeThree;
      }
      
      public function set attributeThree(param1:StatsProgressbar) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1971893150attributeThree;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1971893150attributeThree = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"attributeThree",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get attributeTwo() : StatsProgressbar
      {
         return this._1016575472attributeTwo;
      }
      
      public function set attributeTwo(param1:StatsProgressbar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1016575472attributeTwo;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1016575472attributeTwo = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"attributeTwo",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get bluePaper() : BriskImageDynaLib
      {
         return this._1935219026bluePaper;
      }
      
      public function set bluePaper(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1935219026bluePaper;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1935219026bluePaper = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bluePaper",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get costs() : PriceComponent
      {
         return this._94849606costs;
      }
      
      public function set costs(param1:PriceComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._94849606costs;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costs",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._94849606costs = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr54);
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get dextroButton() : DynamicPlusButton
      {
         return this._443494924dextroButton;
      }
      
      public function set dextroButton(param1:DynamicPlusButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._443494924dextroButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._443494924dextroButton = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dextroButton",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr60);
            }
         }
         addr68:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._800887486flavourText = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : LocaLabel
      {
         return this._1221270899header;
      }
      
      public function set header(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1221270899header;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1221270899header = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoLabel() : LocaLabel
      {
         return this._1213523686infoLabel;
      }
      
      public function set infoLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1213523686infoLabel;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1213523686infoLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get profSlot() : SideSpecialistSlotComponent
      {
         return this._1002918665profSlot;
      }
      
      public function set profSlot(param1:SideSpecialistSlotComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1002918665profSlot;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1002918665profSlot = param1;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"profSlot",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get rehireButton() : MultistateButton
      {
         return this._778037831rehireButton;
      }
      
      public function set rehireButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._778037831rehireButton;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr58:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rehireButton",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._778037831rehireButton = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr58);
         }
         addr72:
      }
   }
}

