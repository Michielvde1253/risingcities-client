package net.bigpoint.cityrama.view.miniLayer.ui
{
   import flash.events.FocusEvent;
   import flashx.textLayout.conversion.TextConverter;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.friends.FriendBookConstants;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.TextInputCursorSave;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class FriendMiniLayer extends MiniLayerWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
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
      
      private var _674613431failIcon:BriskImageDynaLib;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _198043749inviteButton:MultistateButton;
      
      private var _273241018mainGroup:VGroup;
      
      private var _1016041355okIcon:BriskImageDynaLib;
      
      private var _1556596209serverResponseLocaLabel:LocaLabel;
      
      private var _2025208835valueLabel:TextInputCursorSave;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _friendData:String;
      
      private var _isDirty:Boolean = true;
      
      private var _isDirtyText:Boolean = true;
      
      public function FriendMiniLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(_loc1_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc2_)
               {
                  this.width = 540;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr82:
                  this.mxmlContentFactory = new DeferredInstanceFromFunction(this._FriendMiniLayer_Array1_c);
               }
               §§goto(addr88);
            }
            this.height = 313;
            if(_loc2_)
            {
            }
            §§goto(addr82);
         }
         this.showAttentionSign = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr82);
         }
         addr88:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc3_)
                  {
                     return;
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      private function createText() : void
      {
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(this._isDirtyText);
               if(_loc1_)
               {
                  if(§§pop())
                  {
                     if(_loc1_ || _loc1_)
                     {
                        this.title = ResourceManager.getInstance().getString(String("rcl.miniLayer.addfriend"),String("rcl.miniLayer.addfriend.title"));
                        if(_loc1_ || _loc2_)
                        {
                           this.flavourText.textFlow = TextConverter.importToFlow(ResourceManager.getInstance().getString(String("rcl.miniLayer.addfriend"),String("rcl.miniLayer.addfriend.flavour")),TextConverter.TEXT_FIELD_HTML_FORMAT);
                           if(!_loc2_)
                           {
                              §§push(this.valueLabel);
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§push(ResourceManager.getInstance());
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§push(§§pop().getString(String("rcl.miniLayer.addfriend"),String("rcl.miniLayer.addfriend.defaultInput")));
                                    if(!_loc2_)
                                    {
                                       §§pop().text = §§pop();
                                       if(_loc1_ || _loc2_)
                                       {
                                          addr163:
                                          §§push(this.inviteButton);
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             §§push(ResourceManager.getInstance());
                                             if(!(_loc2_ && _loc2_))
                                             {
                                                addr172:
                                                §§push(§§pop().getString(String("rcl.booklayer.friendbook"),String("rcl.booklayer.friendbook.inviteAddFriendButton")));
                                                if(_loc1_ || _loc1_)
                                                {
                                                   §§pop().label = §§pop();
                                                   if(!_loc2_)
                                                   {
                                                      this._isDirtyText = false;
                                                      if(!_loc2_)
                                                      {
                                                         §§push(this.valueLabel);
                                                      }
                                                   }
                                                }
                                                §§pop().toolTip = §§pop();
                                                if(_loc2_ && _loc2_)
                                                {
                                                }
                                                addr395:
                                                §§push(this.okIcon);
                                                if(_loc1_ || _loc1_)
                                                {
                                                   addr553:
                                                   §§push(false);
                                                   if(!_loc2_)
                                                   {
                                                      §§pop().includeInLayout = §§pop();
                                                      if(_loc2_ && _loc2_)
                                                      {
                                                      }
                                                      addr445:
                                                      §§push(this.serverResponseLocaLabel);
                                                      if(!(_loc2_ && Boolean(this)))
                                                      {
                                                         addr454:
                                                         §§push("friendInviteMiniLayer");
                                                         if(!_loc2_)
                                                         {
                                                            §§pop().styleName = §§pop();
                                                            if(!_loc2_)
                                                            {
                                                               addr460:
                                                            }
                                                            §§goto(addr557);
                                                         }
                                                         §§goto(addr556);
                                                      }
                                                      addr555:
                                                      addr556:
                                                      §§pop().styleName = §§pop();
                                                      addr557:
                                                      return;
                                                      §§push("friendInviteMiniLayer");
                                                   }
                                                   §§goto(addr555);
                                                   §§push(this.serverResponseLocaLabel);
                                                }
                                                else
                                                {
                                                   addr508:
                                                   §§push(false);
                                                   if(!_loc2_)
                                                   {
                                                      §§pop().visible = §§pop();
                                                      if(!_loc2_)
                                                      {
                                                         addr516:
                                                         §§push(this.okIcon);
                                                         §§push(false);
                                                      }
                                                      §§goto(addr557);
                                                   }
                                                }
                                                §§pop().includeInLayout = §§pop();
                                                if(!(_loc2_ && _loc1_))
                                                {
                                                   addr525:
                                                   §§push(this.serverResponseLocaLabel);
                                                   if(_loc1_)
                                                   {
                                                      addr545:
                                                      §§pop().text = ResourceManager.getInstance().getString(String("rcl.miniLayer.addfriend"),String("rcl.miniLayer.addfriend.foundfail"));
                                                      if(_loc1_ || _loc2_)
                                                      {
                                                      }
                                                      §§goto(addr557);
                                                   }
                                                   §§goto(addr555);
                                                }
                                                §§goto(addr553);
                                             }
                                             addr165:
                                             §§goto(addr172);
                                             §§push(§§pop().getString(String("rcl.tooltips.friendlist"),String("rcl.tooltips.friendlist.minilayer.invite.button")));
                                          }
                                          §§goto(addr165);
                                          §§push(ResourceManager.getInstance());
                                       }
                                       §§push(this.serverResponseLocaLabel);
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          addr424:
                                          §§push(ResourceManager.getInstance());
                                          if(_loc1_)
                                          {
                                             §§push(§§pop().getString(String("rcl.miniLayer.addfriend"),String("rcl.miniLayer.addfriend.fail")));
                                             if(!(_loc2_ && Boolean(this)))
                                             {
                                                addr442:
                                                §§pop().text = §§pop();
                                                if(!_loc2_)
                                                {
                                                   §§goto(addr445);
                                                }
                                                else
                                                {
                                                   §§goto(addr525);
                                                }
                                             }
                                          }
                                          §§goto(addr545);
                                       }
                                       §§goto(addr454);
                                    }
                                    addr153:
                                    §§pop().toolTip = §§pop();
                                    if(_loc1_ || _loc2_)
                                    {
                                    }
                                    §§push(this.okIcon);
                                    if(!_loc2_)
                                    {
                                       §§push(true);
                                       if(!_loc2_)
                                       {
                                          §§pop().includeInLayout = §§pop();
                                          if(_loc1_ || _loc1_)
                                          {
                                          }
                                          addr323:
                                          §§goto(addr557);
                                       }
                                       §§goto(addr172);
                                    }
                                    §§goto(addr508);
                                 }
                                 addr146:
                                 §§goto(addr153);
                                 §§push(§§pop().getString(String("rcl.tooltips.friendlist"),String("rcl.tooltips.friendlist.minilayer.invite.textfield")));
                              }
                              §§goto(addr146);
                              §§push(ResourceManager.getInstance());
                           }
                           §§goto(addr163);
                           §§push(this.inviteButton);
                        }
                     }
                  }
                  §§push(this._isDirty);
               }
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     §§push(this._friendData);
                     if(!_loc2_)
                     {
                        §§push(FriendBookConstants.EVENT_DATA_INVITE_SUCCESS);
                        if(_loc1_ || Boolean(this))
                        {
                           if(§§pop() == §§pop())
                           {
                              if(_loc1_ || _loc2_)
                              {
                              }
                              addr504:
                              §§push(this.okIcon);
                              if(!_loc2_)
                              {
                                 §§goto(addr508);
                              }
                              §§goto(addr516);
                           }
                           else
                           {
                              §§push(this._friendData);
                              if(!_loc2_)
                              {
                                 §§push(FriendBookConstants.EVENT_DATA_INVITE_FAIL);
                                 if(_loc1_)
                                 {
                                    if(§§pop() == §§pop())
                                    {
                                       if(_loc1_ || _loc1_)
                                       {
                                          §§push(this.failIcon);
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             addr349:
                                             §§push(true);
                                             if(_loc1_ || _loc1_)
                                             {
                                                §§pop().visible = §§pop();
                                                if(_loc2_ && Boolean(this))
                                                {
                                                }
                                                §§goto(addr516);
                                             }
                                             addr496:
                                             §§pop().includeInLayout = §§pop();
                                             if(_loc1_ || _loc1_)
                                             {
                                                §§goto(addr504);
                                             }
                                          }
                                          addr369:
                                          §§push(true);
                                          if(_loc1_ || _loc2_)
                                          {
                                             §§pop().includeInLayout = §§pop();
                                             if(_loc1_)
                                             {
                                                §§push(this.okIcon);
                                                if(!_loc2_)
                                                {
                                                   §§push(false);
                                                   if(!_loc2_)
                                                   {
                                                      §§pop().visible = §§pop();
                                                      if(_loc1_ || Boolean(this))
                                                      {
                                                         §§goto(addr395);
                                                      }
                                                      §§goto(addr553);
                                                   }
                                                   §§goto(addr172);
                                                }
                                                §§goto(addr516);
                                             }
                                             §§goto(addr460);
                                          }
                                          else
                                          {
                                             §§goto(addr496);
                                          }
                                       }
                                       addr365:
                                       §§push(this.failIcon);
                                       if(_loc1_)
                                       {
                                          §§goto(addr369);
                                       }
                                       else
                                       {
                                          addr477:
                                          §§push(true);
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             addr485:
                                             §§pop().visible = §§pop();
                                             if(!(_loc2_ && _loc2_))
                                             {
                                                addr495:
                                                §§push(this.failIcon);
                                                §§push(true);
                                             }
                                             §§goto(addr553);
                                          }
                                       }
                                       §§goto(addr496);
                                    }
                                    else
                                    {
                                       §§push(this._friendData);
                                    }
                                 }
                              }
                           }
                        }
                        addr465:
                        if(§§pop() == §§pop())
                        {
                           if(!_loc2_)
                           {
                              §§push(this.failIcon);
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§goto(addr477);
                              }
                              §§goto(addr495);
                           }
                           §§goto(addr553);
                        }
                     }
                     §§goto(addr465);
                     §§push(FriendBookConstants.EVENT_DATA_INVITE_FAIL_ALLREADY_THERE);
                  }
               }
               §§goto(addr557);
            }
            addr278:
            §§push(this.serverResponseLocaLabel);
            if(_loc1_ || _loc1_)
            {
               §§push(ResourceManager.getInstance());
               if(!_loc2_)
               {
                  §§push(§§pop().getString(String("rcl.miniLayer.addfriend"),String("rcl.miniLayer.addfriend.success")));
                  if(_loc1_ || Boolean(this))
                  {
                     §§pop().text = §§pop();
                     if(!_loc2_)
                     {
                        §§push(this.serverResponseLocaLabel);
                        if(!_loc2_)
                        {
                           §§push("friendInviteMiniLayerSuccess");
                           if(!_loc2_)
                           {
                              §§pop().styleName = §§pop();
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§goto(addr323);
                              }
                              else
                              {
                                 §§goto(addr445);
                              }
                           }
                           §§goto(addr454);
                        }
                        else
                        {
                           §§goto(addr424);
                        }
                     }
                     else
                     {
                        §§goto(addr365);
                     }
                     §§goto(addr557);
                  }
                  §§goto(addr442);
               }
               §§goto(addr545);
            }
            §§goto(addr454);
         }
         §§push(this.failIcon);
         if(_loc1_)
         {
            §§push(false);
            if(!(_loc2_ && _loc2_))
            {
               §§pop().visible = §§pop();
               if(_loc1_)
               {
                  §§push(this.failIcon);
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(false);
                     if(_loc1_)
                     {
                     }
                     §§goto(addr485);
                  }
                  §§goto(addr496);
               }
               §§goto(addr153);
            }
            §§pop().includeInLayout = §§pop();
            if(_loc1_ || _loc1_)
            {
               §§push(this.okIcon);
               if(_loc1_ || _loc1_)
               {
                  §§push(true);
                  if(!_loc2_)
                  {
                     §§pop().visible = §§pop();
                     if(!_loc2_)
                     {
                        §§goto(addr153);
                     }
                     §§goto(addr278);
                  }
                  §§goto(addr172);
               }
               §§goto(addr553);
            }
            §§goto(addr495);
         }
         §§goto(addr349);
      }
      
      private function cleanAll() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this.valueLabel.text = "";
            if(_loc2_)
            {
            }
            §§goto(addr117);
         }
         §§push(this.failIcon);
         if(_loc2_ || Boolean(this))
         {
            §§push(false);
            if(_loc2_ || _loc1_)
            {
               §§pop().visible = §§pop();
               addr113:
               if(!(_loc1_ && _loc1_))
               {
                  §§push(this.failIcon);
               }
               this.serverResponseLocaLabel.text = "";
               §§goto(addr117);
            }
            addr62:
            §§pop().includeInLayout = §§pop();
            if(_loc2_ || _loc1_)
            {
               §§push(this.okIcon);
               if(!(_loc1_ && _loc1_))
               {
                  §§goto(addr105);
               }
               addr105:
               §§push(false);
               if(!(_loc1_ && _loc2_))
               {
                  §§pop().visible = §§pop();
                  if(_loc2_ || _loc2_)
                  {
                     §§push(this.okIcon);
                  }
               }
               §§pop().includeInLayout = §§pop();
               if(_loc1_ && Boolean(this))
               {
               }
               addr117:
               return;
               §§push(false);
            }
            §§goto(addr113);
         }
         §§goto(addr62);
         §§push(false);
      }
      
      public function setData(param1:*) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(!RandomUtilities.isEqual(param1,this._friendData))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this._isDirty = true;
         if(_loc3_ || Boolean(this))
         {
            this._friendData = param1 as String;
            if(_loc3_ || param1)
            {
               this.invalidateProperties();
            }
         }
         addr67:
      }
      
      private function _FriendMiniLayer_Array1_c() : Array
      {
         return [this._FriendMiniLayer_VGroup1_i()];
      }
      
      private function _FriendMiniLayer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            addr90:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr95:
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr128);
            }
            §§goto(addr112);
         }
         _loc1_.paddingTop = 10;
         if(_loc3_)
         {
            _loc1_.paddingBottom = 45;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.gap = 2;
                  if(_loc2_)
                  {
                  }
               }
               addr112:
               this.mainGroup = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
                  BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
               }
               addr128:
               return _loc1_;
            }
            addr80:
            _loc1_.id = "mainGroup";
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr90);
            }
            §§goto(addr95);
         }
         _loc1_.mxmlContent = [this._FriendMiniLayer_LocaLabel1_i(),this._FriendMiniLayer_Group1_c(),this._FriendMiniLayer_Group9_c(),this._FriendMiniLayer_MultistateButton1_i()];
         if(_loc3_)
         {
            §§goto(addr80);
         }
         §§goto(addr90);
      }
      
      private function _FriendMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.height = 45;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr100);
         }
         _loc1_.percentWidth = 85;
         if(_loc3_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(_loc2_ && Boolean(this))
            {
            }
            addr84:
            this.flavourText = _loc1_;
            if(_loc3_ || Boolean(this))
            {
               BindingManager.executeBindings(this,"flavourText",this.flavourText);
            }
            §§goto(addr100);
         }
         _loc1_.id = "flavourText";
         if(!(_loc2_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               addr100:
               return _loc1_;
            }
         }
         §§goto(addr84);
      }
      
      private function _FriendMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._FriendMiniLayer_VGroup2_c(),this._FriendMiniLayer_VGroup3_c()];
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr60);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr60:
         return _loc1_;
      }
      
      private function _FriendMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._FriendMiniLayer_Group2_c()];
            if(!_loc3_)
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
      
      private function _FriendMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._FriendMiniLayer_BriskImageDynaLib1_c(),this._FriendMiniLayer_BriskMCDynaLib1_c(),this._FriendMiniLayer_BriskMCDynaLib2_c()];
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _FriendMiniLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quadrillepaper_small";
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr59);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr59);
            }
         }
         addr59:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FriendMiniLayer_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.right = -10;
            if(_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_paperPopup";
               if(_loc3_)
               {
               }
               _loc1_.height = 98;
               addr52:
               if(_loc3_ || _loc2_)
               {
                  _loc1_.top = 14;
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr82);
                  }
               }
            }
            _loc1_.dynaMCSourceName = "stickytape_right";
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr52);
            }
            §§goto(addr82);
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _FriendMiniLayer_BriskMCDynaLib2_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaMCSourceName = "stickytape_left";
               if(_loc3_)
               {
                  _loc1_.height = 98;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               _loc1_.top = 14;
               §§goto(addr62);
            }
            _loc1_.left = -10;
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr62);
            }
            §§goto(addr89);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               addr89:
               _loc1_.document = this;
               §§goto(addr62);
            }
         }
         addr62:
         if(_loc3_ || Boolean(_loc1_))
         {
         }
         return _loc1_;
      }
      
      private function _FriendMiniLayer_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalAlign = "top";
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
               }
               §§goto(addr74);
            }
            §§goto(addr53);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_)
         {
            addr53:
            _loc1_.mxmlContent = [this._FriendMiniLayer_Group3_c(),this._FriendMiniLayer_Group4_c(),this._FriendMiniLayer_BriskImageDynaLib6_c(),this._FriendMiniLayer_HGroup3_c()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr74);
            }
            _loc1_.document = this;
            §§goto(addr74);
         }
         addr74:
         return _loc1_;
      }
      
      private function _FriendMiniLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 14;
            if(_loc3_ || Boolean(_loc1_))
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
         return _loc1_;
      }
      
      private function _FriendMiniLayer_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 220;
            if(_loc2_)
            {
            }
            §§goto(addr52);
         }
         _loc1_.mxmlContent = [this._FriendMiniLayer_HGroup1_c()];
         if(!(_loc2_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr52:
         return _loc1_;
      }
      
      private function _FriendMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.width = 220;
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.verticalAlign = "middle";
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.mxmlContent = [this._FriendMiniLayer_BriskImageDynaLib2_c(),this._FriendMiniLayer_Group5_c(),this._FriendMiniLayer_HGroup2_c()];
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr88);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr88);
               }
            }
         }
         _loc1_.document = this;
         addr88:
         return _loc1_;
      }
      
      private function _FriendMiniLayer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_mainbar_icon_population";
               if(_loc3_)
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
      
      private function _FriendMiniLayer_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 6;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr50);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.document = this;
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _FriendMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._FriendMiniLayer_BriskImageDynaLib3_c(),this._FriendMiniLayer_Group6_c(),this._FriendMiniLayer_BriskImageDynaLib5_c()];
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr77);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _FriendMiniLayer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "friendincentive_balken_bg_links";
               if(_loc2_ || _loc3_)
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
      
      private function _FriendMiniLayer_Group6_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._FriendMiniLayer_BriskImageDynaLib4_c(),this._FriendMiniLayer_TextInputCursorSave1_i()];
            if(_loc2_ || _loc3_)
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
      
      private function _FriendMiniLayer_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.width = 146;
            if(_loc2_)
            {
            }
            §§goto(addr59);
         }
         _loc1_.dynaLibName = "gui_popups_FriendBook";
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaBmpSourceName = "friendincentive_balken_bg_mitte";
            if(_loc3_)
            {
            }
            §§goto(addr59);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         addr59:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FriendMiniLayer_TextInputCursorSave1_i() : TextInputCursorSave
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TextInputCursorSave = new TextInputCursorSave();
         if(!_loc2_)
         {
            _loc1_.width = 140;
            if(_loc3_)
            {
               _loc1_.verticalCenter = 1;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.text = "Das ist ein langer name hier einlanger";
                     if(_loc3_)
                     {
                        _loc1_.selectable = true;
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                     _loc1_.styleName = "numStepper";
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr111);
               }
               addr84:
               _loc1_.id = "valueLabel";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr111);
               }
               §§goto(addr116);
            }
            _loc1_.addEventListener("focusIn",this.__valueLabel_focusIn);
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr84);
            }
            §§goto(addr116);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            addr111:
            this.valueLabel = _loc1_;
            if(_loc3_)
            {
               addr116:
               BindingManager.executeBindings(this,"valueLabel",this.valueLabel);
            }
            return _loc1_;
         }
         §§goto(addr116);
      }
      
      public function __valueLabel_focusIn(param1:FocusEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.cleanAll();
         }
      }
      
      private function _FriendMiniLayer_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "friendincentive_balken_bg_rechts";
               if(_loc3_ || _loc2_)
               {
               }
               addr59:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr59);
               }
            }
         }
         return _loc1_;
      }
      
      private function _FriendMiniLayer_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.width = 190;
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_paperPopup";
               if(_loc3_)
               {
               }
               addr58:
               _loc1_.document = this;
            }
            _loc1_.dynaBmpSourceName = "head_line";
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr58);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FriendMiniLayer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.gap = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.width = 220;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr90);
            }
            addr57:
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               §§goto(addr62);
            }
            §§goto(addr95);
         }
         _loc1_.paddingLeft = -18;
         if(_loc3_)
         {
            §§goto(addr57);
         }
         addr62:
         _loc1_.verticalAlign = "middle";
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._FriendMiniLayer_Group7_c(),this._FriendMiniLayer_Group8_c(),this._FriendMiniLayer_LocaLabel2_i()];
            if(_loc3_ || _loc2_)
            {
            }
         }
         addr90:
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr95:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _FriendMiniLayer_Group7_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._FriendMiniLayer_BriskImageDynaLib7_i(),this._FriendMiniLayer_BriskImageDynaLib8_i()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr48);
            }
         }
         _loc1_.document = this;
         addr48:
         return _loc1_;
      }
      
      private function _FriendMiniLayer_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.measuredWidth = 0;
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_FriendBook";
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr71);
            }
            addr56:
            _loc1_.includeInLayout = false;
            if(!_loc3_)
            {
               addr61:
               _loc1_.id = "failIcon";
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr71);
               }
            }
            §§goto(addr88);
         }
         _loc1_.dynaBmpSourceName = "friendadd_fail";
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.visible = false;
            if(_loc2_)
            {
               §§goto(addr56);
            }
            §§goto(addr61);
         }
         addr71:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               addr88:
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               addr103:
               BindingManager.executeBindings(this,"failIcon",this.failIcon);
            }
            §§goto(addr109);
         }
         this.failIcon = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr103);
         }
         addr109:
         return _loc1_;
      }
      
      private function _FriendMiniLayer_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.measuredHeight = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.measuredWidth = 0;
               if(_loc3_)
               {
               }
            }
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr72);
         }
         _loc1_.dynaBmpSourceName = "checkmark_green";
         if(_loc3_)
         {
            _loc1_.visible = false;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr72:
               _loc1_.includeInLayout = false;
               if(!_loc2_)
               {
                  _loc1_.id = "okIcon";
                  if(_loc3_ || _loc3_)
                  {
                     addr87:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           addr99:
                           _loc1_.document = this;
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                        }
                        addr114:
                        BindingManager.executeBindings(this,"okIcon",this.okIcon);
                     }
                  }
                  §§goto(addr120);
               }
               this.okIcon = _loc1_;
               if(_loc3_)
               {
                  §§goto(addr114);
               }
               addr120:
               return _loc1_;
            }
            §§goto(addr99);
         }
         §§goto(addr87);
      }
      
      private function _FriendMiniLayer_Group8_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 10;
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               §§goto(addr50);
            }
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _FriendMiniLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "friendInviteMiniLayer";
            if(!_loc3_)
            {
               _loc1_.maxWidth = 150;
               if(!_loc3_)
               {
                  _loc1_.maxHeight = 30;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr78:
                  this.serverResponseLocaLabel = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr89);
               }
               §§goto(addr83);
            }
            _loc1_.id = "serverResponseLocaLabel";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr78);
         }
         addr83:
         BindingManager.executeBindings(this,"serverResponseLocaLabel",this.serverResponseLocaLabel);
         addr89:
         return _loc1_;
      }
      
      private function _FriendMiniLayer_Group9_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 4;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr39);
         }
         _loc1_.document = this;
         addr39:
         return _loc1_;
      }
      
      private function _FriendMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 204;
            if(_loc3_ || _loc2_)
            {
               _loc1_.imageNameLeft = "button_icon_checkmark";
               if(!_loc2_)
               {
                  _loc1_.libNameLeft = "gui_popups_FriendBook";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr74:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr95);
                  }
                  §§goto(addr84);
               }
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               addr84:
               this.inviteButton = _loc1_;
               if(!_loc2_)
               {
                  addr89:
                  BindingManager.executeBindings(this,"inviteButton",this.inviteButton);
               }
               addr95:
               return _loc1_;
            }
            §§goto(addr89);
         }
         _loc1_.id = "inviteButton";
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr74);
         }
         §§goto(addr89);
      }
      
      [Bindable(event="propertyChange")]
      public function get failIcon() : BriskImageDynaLib
      {
         return this._674613431failIcon;
      }
      
      public function set failIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._674613431failIcon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr37:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     addr43:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"failIcon",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._674613431failIcon = param1;
         if(!_loc3_)
         {
            §§goto(addr37);
         }
         §§goto(addr43);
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
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._800887486flavourText = param1;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get inviteButton() : MultistateButton
      {
         return this._198043749inviteButton;
      }
      
      public function set inviteButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._198043749inviteButton;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._198043749inviteButton = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"inviteButton",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : VGroup
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._273241018mainGroup;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._273241018mainGroup = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get okIcon() : BriskImageDynaLib
      {
         return this._1016041355okIcon;
      }
      
      public function set okIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1016041355okIcon;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"okIcon",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._1016041355okIcon = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr62:
            return;
         }
         §§goto(addr54);
      }
      
      [Bindable(event="propertyChange")]
      public function get serverResponseLocaLabel() : LocaLabel
      {
         return this._1556596209serverResponseLocaLabel;
      }
      
      public function set serverResponseLocaLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1556596209serverResponseLocaLabel;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1556596209serverResponseLocaLabel = param1;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"serverResponseLocaLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get valueLabel() : TextInputCursorSave
      {
         return this._2025208835valueLabel;
      }
      
      public function set valueLabel(param1:TextInputCursorSave) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2025208835valueLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._2025208835valueLabel = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"valueLabel",_loc2_,param1));
         addr72:
      }
   }
}

