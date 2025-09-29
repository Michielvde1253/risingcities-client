package net.bigpoint.cityrama.view.friendBook.ui.components.tabsContent
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.friends.FriendBookConstants;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.StepMarkerBarComponent;
   import net.bigpoint.cityrama.view.friendBook.ui.components.FriendBonusLocked;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class FriendTemplateInvite extends Group
   {
      private var _1333138097addFriendButton:MultistateButton;
      
      private var _2070966051addTeaserLabel:LocaLabel;
      
      private var _729754967emailInviteButton:MultistateButton;
      
      private var _1684755691flavorText:LocaLabel;
      
      private var _1115058732headline:LocaLabel;
      
      private var _1507772584headlineRight:LocaLabel;
      
      private var _1397419052incentiveGroup:VGroup;
      
      private var _2139048973stepMarkerBar:StepMarkerBarComponent;
      
      private var _1449803396teaserLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _currentProggress:int = -3;
      
      public function FriendTemplateInvite()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
               §§goto(addr65);
            }
            §§goto(addr58);
         }
         this.percentWidth = 100;
         if(!_loc1_)
         {
            this.percentHeight = 100;
            if(_loc2_)
            {
               addr58:
               this.mxmlContent = [this._FriendTemplateInvite_VGroup1_c()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr65);
         }
         addr65:
         this.addEventListener("creationComplete",this.___FriendTemplateInvite_Group1_creationComplete);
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
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.flavorText.text = LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.invite_flavor");
            if(!_loc3_)
            {
               this.headline.text = LocaUtils.getString("rcl.booklayer.treasury","rcl.booklayer.treasury.comingsoon").toUpperCase();
               if(!(_loc3_ && _loc2_))
               {
                  this.headlineRight.text = LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.inviteAddHeadline").toUpperCase();
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     this.addTeaserLabel.text = LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.inviteAddDescription");
                     if(_loc2_)
                     {
                     }
                  }
                  addr130:
                  this.addFriendButton.toolTip = LocaUtils.getString("rcl.tooltips.friendlist","rcl.tooltips.friendlist.invite.inviteingame.button");
                  addr124:
                  addr126:
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr145);
               }
               §§goto(addr144);
            }
            §§push(this.addFriendButton);
            if(!_loc3_)
            {
               §§push(LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.inviteAddFriendButton"));
               if(!(_loc3_ && _loc3_))
               {
                  §§pop().label = §§pop().toUpperCase();
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr124);
               }
               §§goto(addr130);
            }
            §§goto(addr126);
         }
         this.teaserLabel.text = LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.inviteMailToDescription");
         if(_loc2_)
         {
            §§push(this.emailInviteButton);
            if(_loc2_)
            {
               §§push(LocaUtils.getString("rcl.booklayer.friendbook","rcl.booklayer.friendbook.inviteMailToFriendButton"));
               if(_loc2_)
               {
                  §§pop().label = §§pop().toUpperCase();
                  if(_loc2_)
                  {
                  }
                  §§goto(addr130);
               }
            }
            §§goto(addr144);
         }
         addr144:
         this.emailInviteButton.toolTip = LocaUtils.getString("rcl.tooltips.friendlist","rcl.tooltips.friendlist.invite.inviteemail.button");
         addr145:
      }
      
      private function onInviteTrigger(param1:Event = null) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Event = new Event(FriendBookConstants.EVENT_FRIEND_BUTTON_INGAME_INVITE,true,false);
         if(!_loc4_)
         {
            dispatchEvent(_loc2_);
         }
      }
      
      private function onEmailTrigger(param1:Event = null) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Event = new Event(FriendBookConstants.EVENT_FRIEND_BUTTON_SLAYER_EMAIL,true,false);
         if(_loc4_ || Boolean(param1))
         {
            dispatchEvent(_loc2_);
         }
      }
      
      private function handleIncentiveRewardClick() : void
      {
      }
      
      private function _FriendTemplateInvite_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            _loc1_.mxmlContent = [this._FriendTemplateInvite_Group2_c(),this._FriendTemplateInvite_HGroup1_c()];
            §§goto(addr41);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            addr41:
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr75);
            }
            _loc1_.document = this;
            §§goto(addr75);
         }
         addr75:
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._FriendTemplateInvite_LocaLabel1_i()];
               if(_loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr68);
         }
         _loc1_.document = this;
         addr68:
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.width = 700;
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc2_)
                  {
                     _loc1_.styleName = "flavorText";
                     if(!_loc2_)
                     {
                        _loc1_.id = "flavorText";
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        _loc1_.document = this;
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                     this.flavorText = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
               }
               BindingManager.executeBindings(this,"flavorText",this.flavorText);
            }
         }
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._FriendTemplateInvite_Group3_c(),this._FriendTemplateInvite_Group7_c()];
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr46);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr46);
            }
         }
         addr46:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._FriendTemplateInvite_BriskImageDynaLib1_c(),this._FriendTemplateInvite_VGroup2_i(),this._FriendTemplateInvite_BriskMCDynaLib1_c()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "quadrillepaper_medium";
               if(_loc2_)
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
      
      private function _FriendTemplateInvite_VGroup2_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.left = 0;
            if(!_loc3_)
            {
               _loc1_.right = 0;
               if(_loc3_)
               {
               }
               addr117:
               BindingManager.executeBindings(this,"incentiveGroup",this.incentiveGroup);
               §§goto(addr123);
            }
            _loc1_.top = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.bottom = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                  }
                  addr90:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                     addr123:
                     return _loc1_;
                  }
               }
               addr85:
               _loc1_.id = "incentiveGroup";
               if(_loc2_)
               {
                  §§goto(addr90);
               }
               §§goto(addr117);
            }
            this.incentiveGroup = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr117);
         }
         _loc1_.mxmlContent = [this._FriendTemplateInvite_Group4_c(),this._FriendTemplateInvite_Group5_c(),this._FriendTemplateInvite_HGroup3_c(),this._FriendTemplateInvite_StepMarkerBarComponent1_i(),this._FriendTemplateInvite_Group6_c(),this._FriendTemplateInvite_LocaLabel3_i(),this._FriendTemplateInvite_MultistateButton1_i()];
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr85);
         }
         §§goto(addr90);
      }
      
      private function _FriendTemplateInvite_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.height = 28;
            if(_loc2_)
            {
            }
            §§goto(addr50);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.width = 400;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr68);
         }
         _loc1_.mxmlContent = [this._FriendTemplateInvite_HGroup2_c(),this._FriendTemplateInvite_LocaLabel2_i()];
         if(_loc3_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr68);
               }
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.width = 400;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.gap = 0;
               if(_loc2_ || Boolean(this))
               {
               }
            }
            _loc1_.mxmlContent = [this._FriendTemplateInvite_BriskImageDynaLib2_c(),this._FriendTemplateInvite_BriskImageDynaLib3_c(),this._FriendTemplateInvite_BriskImageDynaLib4_c()];
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr82);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr82:
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
               if(_loc2_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(_loc2_)
               {
               }
               addr69:
               _loc1_.document = this;
               §§goto(addr72);
            }
         }
         _loc1_.percentWidth = 100;
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            addr72:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _FriendTemplateInvite_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr62);
            }
            §§goto(addr59);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr59:
               _loc1_.document = this;
               §§goto(addr62);
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.bottom = 6;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr89);
               }
               §§goto(addr67);
            }
            _loc1_.styleName = "friendPaperHeadlineWhite";
            if(_loc3_)
            {
               _loc1_.id = "headline";
               if(_loc3_ || _loc3_)
               {
                  addr67:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr89);
               }
            }
         }
         BindingManager.executeBindings(this,"headline",this.headline);
         addr89:
         this.headline = _loc1_;
         if(_loc2_ && Boolean(this))
         {
         }
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 8;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._FriendTemplateInvite_FriendBonusLocked1_c(),this._FriendTemplateInvite_FriendBonusLocked2_c(),this._FriendTemplateInvite_FriendBonusLocked3_c()];
               if(_loc3_)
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
      
      private function _FriendTemplateInvite_FriendBonusLocked1_c() : FriendBonusLocked
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:FriendBonusLocked = new FriendBonusLocked();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.addEventListener("click",this.___FriendTemplateInvite_FriendBonusLocked1_click);
            if(_loc2_)
            {
            }
            §§goto(addr46);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr46:
         return _loc1_;
      }
      
      public function ___FriendTemplateInvite_FriendBonusLocked1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.handleIncentiveRewardClick();
         }
      }
      
      private function _FriendTemplateInvite_FriendBonusLocked2_c() : FriendBonusLocked
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:FriendBonusLocked = new FriendBonusLocked();
         if(!(_loc3_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr39);
         }
         _loc1_.document = this;
         addr39:
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_FriendBonusLocked3_c() : FriendBonusLocked
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:FriendBonusLocked = new FriendBonusLocked();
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
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_StepMarkerBarComponent1_i() : StepMarkerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StepMarkerBarComponent = new StepMarkerBarComponent();
         if(!_loc3_)
         {
            _loc1_.width = 400;
            if(!_loc3_)
            {
               _loc1_.id = "stepMarkerBar";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr69);
            }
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
            this.stepMarkerBar = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr69);
         }
         BindingManager.executeBindings(this,"stepMarkerBar",this.stepMarkerBar);
         addr69:
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 6;
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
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
      
      private function _FriendTemplateInvite_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.width = 320;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr89);
               }
               addr72:
               _loc1_.document = this;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr89);
            }
            _loc1_.styleName = "friendNameOwnLabel";
            if(_loc3_)
            {
               _loc1_.id = "teaserLabel";
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr99);
            }
            §§goto(addr89);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               §§goto(addr72);
            }
         }
         addr89:
         this.teaserLabel = _loc1_;
         if(_loc3_ || _loc3_)
         {
            addr99:
            BindingManager.executeBindings(this,"teaserLabel",this.teaserLabel);
         }
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 204;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.imageNameLeft = "button_icon_friend";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.libNameLeft = "gui_popups_FriendBook";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr101);
               }
               _loc1_.addEventListener("click",this.__emailInviteButton_click);
               if(_loc3_)
               {
                  _loc1_.id = "emailInviteButton";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  §§goto(addr101);
               }
               §§goto(addr96);
            }
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr96:
            this.emailInviteButton = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr101);
         }
         addr101:
         BindingManager.executeBindings(this,"emailInviteButton",this.emailInviteButton);
         return _loc1_;
      }
      
      public function __emailInviteButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.onEmailTrigger(param1);
         }
      }
      
      private function _FriendTemplateInvite_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.top = 0;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr69);
            }
         }
         _loc1_.horizontalCenter = 0;
         if(!_loc2_)
         {
            _loc1_.dynaMCSourceName = "stickytape_top";
            if(_loc3_)
            {
               §§goto(addr69);
            }
            addr69:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr74:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _FriendTemplateInvite_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._FriendTemplateInvite_VGroup3_c(),this._FriendTemplateInvite_VGroup4_c(),this._FriendTemplateInvite_BriskMCDynaLib2_c()];
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr48);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr48);
            }
         }
         addr48:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.gap = 0;
            if(_loc2_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._FriendTemplateInvite_Group8_c(),this._FriendTemplateInvite_BriskImageDynaLib5_c()];
               if(_loc2_)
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
         }
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_Group8_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.height = 3;
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quadrillepaper_bg";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.left = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.right = 0;
               if(_loc2_)
               {
               }
               §§goto(addr101);
            }
            addr91:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§goto(addr101);
               }
            }
            §§goto(addr101);
         }
         _loc1_.top = 0;
         if(!_loc2_)
         {
            _loc1_.bottom = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._FriendTemplateInvite_Group9_c(),this._FriendTemplateInvite_Group10_c(),this._FriendTemplateInvite_Group11_c(),this._FriendTemplateInvite_LocaLabel5_i(),this._FriendTemplateInvite_Group12_c(),this._FriendTemplateInvite_MultistateButton2_i()];
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr101);
               }
            }
            addr101:
            _loc1_.document = this;
            return _loc1_;
         }
         §§goto(addr91);
      }
      
      private function _FriendTemplateInvite_Group9_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 28;
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr45);
         }
         _loc1_.document = this;
         addr45:
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_Group10_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 200;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._FriendTemplateInvite_HGroup4_c(),this._FriendTemplateInvite_LocaLabel4_i()];
               if(_loc3_)
               {
               }
               §§goto(addr61);
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr58:
               _loc1_.document = this;
               §§goto(addr61);
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 200;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.gap = 0;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr82);
            }
            §§goto(addr74);
         }
         _loc1_.mxmlContent = [this._FriendTemplateInvite_BriskImageDynaLib6_c(),this._FriendTemplateInvite_BriskImageDynaLib7_c(),this._FriendTemplateInvite_BriskImageDynaLib8_c()];
         if(!(_loc3_ && _loc3_))
         {
            addr74:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr82);
         }
         addr82:
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
         if(_loc3_)
         {
            §§goto(addr49);
         }
         addr49:
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr73);
            }
            _loc1_.percentWidth = 100;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr73);
            }
         }
         addr73:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr66);
               }
            }
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.bottom = 6;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            _loc1_.maxDisplayedLines = 1;
            §§goto(addr39);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_)
         {
            addr39:
            if(!_loc3_)
            {
               _loc1_.styleName = "friendPaperHeadlineWhite";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.id = "headlineRight";
                  if(_loc2_ || _loc3_)
                  {
                     addr78:
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  this.headlineRight = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr99);
            }
            BindingManager.executeBindings(this,"headlineRight",this.headlineRight);
            addr99:
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      private function _FriendTemplateInvite_Group11_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.height = 6;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr49);
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.width = 200;
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ && _loc2_)
               {
               }
               addr47:
               _loc1_.styleName = "optionsLabel";
               if(_loc2_)
               {
               }
               addr67:
               _loc1_.document = this;
               if(!(_loc2_ && _loc3_))
               {
                  addr84:
                  this.addTeaserLabel = _loc1_;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr100);
               }
               §§goto(addr94);
            }
            _loc1_.id = "addTeaserLabel";
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  addr94:
                  BindingManager.executeBindings(this,"addTeaserLabel",this.addTeaserLabel);
                  addr100:
                  return _loc1_;
               }
               §§goto(addr84);
            }
            §§goto(addr67);
         }
         _loc1_.maxDisplayedLines = 3;
         if(_loc2_)
         {
         }
         §§goto(addr47);
      }
      
      private function _FriendTemplateInvite_Group12_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 20;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr40);
            }
         }
         _loc1_.document = this;
         addr40:
         return _loc1_;
      }
      
      private function _FriendTemplateInvite_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.width = 204;
            if(!_loc2_)
            {
               _loc1_.imageNameLeft = "button_icon_addfriend";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.libNameLeft = "gui_popups_FriendBook";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.addEventListener("click",this.__addFriendButton_click);
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.id = "addFriendButton";
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  addr91:
                  this.addFriendButton = _loc1_;
                  if(!_loc2_)
                  {
                     addr96:
                     BindingManager.executeBindings(this,"addFriendButton",this.addFriendButton);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr91);
         }
         §§goto(addr96);
      }
      
      public function __addFriendButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.onInviteTrigger(param1);
         }
      }
      
      private function _FriendTemplateInvite_BriskMCDynaLib2_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.top = 0;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               addr69:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     addr79:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.dynaMCSourceName = "stickytape_top";
            if(!_loc2_)
            {
               §§goto(addr69);
            }
            §§goto(addr79);
         }
         return _loc1_;
      }
      
      public function ___FriendTemplateInvite_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get addFriendButton() : MultistateButton
      {
         return this._1333138097addFriendButton;
      }
      
      public function set addFriendButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1333138097addFriendButton;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1333138097addFriendButton = param1;
                  if(!(_loc3_ && _loc3_))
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
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"addFriendButton",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get addTeaserLabel() : LocaLabel
      {
         return this._2070966051addTeaserLabel;
      }
      
      public function set addTeaserLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2070966051addTeaserLabel;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._2070966051addTeaserLabel = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"addTeaserLabel",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get emailInviteButton() : MultistateButton
      {
         return this._729754967emailInviteButton;
      }
      
      public function set emailInviteButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._729754967emailInviteButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr36:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"emailInviteButton",_loc2_,param1));
                  }
               }
            }
            §§goto(addr50);
         }
         this._729754967emailInviteButton = param1;
         if(!_loc4_)
         {
            §§goto(addr36);
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavorText() : LocaLabel
      {
         return this._1684755691flavorText;
      }
      
      public function set flavorText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1684755691flavorText;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1684755691flavorText = param1;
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get headline() : LocaLabel
      {
         return this._1115058732headline;
      }
      
      public function set headline(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1115058732headline;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1115058732headline = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headline",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get headlineRight() : LocaLabel
      {
         return this._1507772584headlineRight;
      }
      
      public function set headlineRight(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1507772584headlineRight;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1507772584headlineRight = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headlineRight",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get incentiveGroup() : VGroup
      {
         return this._1397419052incentiveGroup;
      }
      
      public function set incentiveGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1397419052incentiveGroup;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"incentiveGroup",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1397419052incentiveGroup = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  §§goto(addr55);
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get stepMarkerBar() : StepMarkerBarComponent
      {
         return this._2139048973stepMarkerBar;
      }
      
      public function set stepMarkerBar(param1:StepMarkerBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2139048973stepMarkerBar;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr73);
         }
         this._2139048973stepMarkerBar = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stepMarkerBar",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get teaserLabel() : LocaLabel
      {
         return this._1449803396teaserLabel;
      }
      
      public function set teaserLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1449803396teaserLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1449803396teaserLabel = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"teaserLabel",_loc2_,param1));
                  }
               }
            }
         }
      }
   }
}

