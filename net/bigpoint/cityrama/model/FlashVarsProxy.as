package net.bigpoint.cityrama.model
{
   import net.bigpoint.cityrama.init.SystemManager;
   import net.bigpoint.cityrama.model.developertools.DeveloperSettingsProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class FlashVarsProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "FlashVarsProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         NAME = "FlashVarsProxy";
      }
      
      private var _developerSettingsProxy:DeveloperSettingsProxy;
      
      private var _configProxy:GameConfigProxy;
      
      public function FlashVarsProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param2))
         {
            super(param1,param2);
         }
      }
      
      public function get policyPort() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.policyPort == null)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  return 8080;
               }
            }
         }
         return parseInt(SystemManager.rawStage.loaderInfo.parameters.policyPort);
      }
      
      public function get marketMaintenance() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.marketMaintenance == null)
            {
               if(_loc1_)
               {
               }
               §§goto(addr46);
            }
            addr46:
            return §§pop();
            §§push(true);
         }
         §§push(false);
         if(_loc1_ || Boolean(this))
         {
            return §§pop();
         }
         §§goto(addr46);
      }
      
      public function get pmsMaintenance() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.pmsMaintenance == null)
            {
               if(_loc2_)
               {
               }
               §§goto(addr29);
            }
            addr29:
            return §§pop();
            §§push(true);
         }
         §§push(false);
         if(!_loc2_)
         {
            return §§pop();
         }
         §§goto(addr29);
      }
      
      public function get newsscreenGfxId() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            if(SystemManager.rawStage.loaderInfo.parameters.newsscreenGfxId != null)
            {
               if(!(_loc1_ && _loc1_))
               {
                  return SystemManager.rawStage.loaderInfo.parameters.newsscreenGfxId;
               }
            }
         }
         return "0";
      }
      
      public function get newsscreenLocaleId() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            if(SystemManager.rawStage.loaderInfo.parameters.newsscreenLocaId != null)
            {
               if(_loc2_ || _loc2_)
               {
                  return SystemManager.rawStage.loaderInfo.parameters.newsscreenLocaId;
               }
            }
         }
         return "0";
      }
      
      public function get isChrome() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            if(SystemManager.rawStage.loaderInfo.parameters.isChrome != null)
            {
               if(!(_loc1_ && Boolean(this)))
               {
                  return SystemManager.rawStage.loaderInfo.parameters.isChrome;
               }
            }
         }
         return false;
      }
      
      public function get keepAliveUrl() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.keepAliveUrl == null)
            {
               if(_loc1_)
               {
                  return null;
               }
            }
         }
         return SystemManager.rawStage.loaderInfo.parameters.keepAliveUrl;
      }
      
      public function get connectionUrl() : String
      {
         return SystemManager.rawStage.loaderInfo.parameters.connectionUrl;
      }
      
      public function get path() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            if(SystemManager.rawStage.loaderInfo.parameters.path == null)
            {
               if(_loc1_ && Boolean(this))
               {
               }
            }
            return SystemManager.rawStage.loaderInfo.parameters.path;
         }
         return "";
      }
      
      public function get userId() : uint
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.uid == null)
            {
               if(_loc1_ && Boolean(this))
               {
               }
            }
            return SystemManager.rawStage.loaderInfo.parameters.uid;
         }
         return this.developerSettingsProxy.devUserId;
      }
      
      public function get lang() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.lang == null)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            else
            {
               §§push(SystemManager.rawStage.loaderInfo.parameters.lang == "");
               if(_loc2_)
               {
                  if(!§§pop())
                  {
                     if(_loc1_ && _loc1_)
                     {
                     }
                  }
                  addr78:
                  if(§§pop())
                  {
                     if(!(_loc1_ && Boolean(this)))
                     {
                        return "en";
                     }
                  }
               }
               §§pop();
               if(!_loc1_)
               {
                  §§goto(addr78);
                  §§push(SystemManager.rawStage.loaderInfo.parameters.lang == " ");
               }
            }
            return SystemManager.rawStage.loaderInfo.parameters.lang;
         }
         return this.developerSettingsProxy.language;
      }
      
      public function get sid() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.sid == null)
            {
               if(!(_loc1_ && _loc2_))
               {
                  return "";
               }
            }
         }
         return SystemManager.rawStage.loaderInfo.parameters.sid;
      }
      
      public function get supportURL() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.supportUrl == null)
            {
               if(!(_loc1_ && _loc1_))
               {
                  return "";
               }
            }
         }
         return SystemManager.rawStage.loaderInfo.parameters.supportUrl;
      }
      
      public function get logOutURL() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            if(SystemManager.rawStage.loaderInfo.parameters.logoutUrl == null)
            {
               if(_loc2_)
               {
                  return "";
               }
            }
         }
         return SystemManager.rawStage.loaderInfo.parameters.logoutUrl;
      }
      
      public function get profileUri() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.profileUrl == null)
            {
               if(_loc1_ && _loc2_)
               {
               }
            }
            return SystemManager.rawStage.loaderInfo.parameters.profileUrl;
         }
         return "";
      }
      
      public function get forumURL() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            if(SystemManager.rawStage.loaderInfo.parameters.forumUrl == null)
            {
               if(!(_loc2_ && _loc1_))
               {
                  return "";
               }
            }
         }
         return SystemManager.rawStage.loaderInfo.parameters.forumUrl;
      }
      
      public function get paymentURL() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.paymentUrl == null)
            {
               if(_loc1_ || Boolean(this))
               {
               }
            }
            return SystemManager.rawStage.loaderInfo.parameters.paymentUrl;
         }
         return "/?action=internalPayment";
      }
      
      public function getPaymentURLSubcat(param1:String) : String
      {
         return param1;
      }
      
      public function get cvXmlPath() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(SystemManager.rawStage.loaderInfo.parameters.cvtagfilepath == null);
            if(_loc1_)
            {
               if(!§§pop())
               {
                  if(_loc1_ || Boolean(this))
                  {
                  }
               }
               addr67:
               if(§§pop())
               {
                  if(_loc1_ || Boolean(this))
                  {
                     return "xml/cvFileLinks.xml";
                  }
               }
               §§goto(addr77);
            }
            §§pop();
            if(_loc1_ || _loc1_)
            {
            }
            addr77:
            return SystemManager.rawStage.loaderInfo.parameters.cvtagfilepath;
         }
         §§goto(addr67);
         §§push(SystemManager.rawStage.loaderInfo.parameters.cvtagfilepath == "");
      }
      
      public function get debugMode() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(SystemManager.rawStage.loaderInfo.parameters.debugMode == null);
            if(_loc1_ || _loc1_)
            {
               if(!§§pop())
               {
                  §§goto(addr93);
               }
               if(§§pop())
               {
                  if(_loc2_ && _loc1_)
                  {
                  }
                  §§goto(addr93);
               }
               §§goto(addr86);
            }
            §§goto(addr85);
         }
         §§push(false);
         if(_loc1_ || Boolean(this))
         {
            addr85:
            return §§pop();
         }
         addr93:
         if(_loc1_ || _loc1_)
         {
            §§pop();
            if(!(_loc2_ && _loc2_))
            {
               §§push(SystemManager.rawStage.loaderInfo.parameters.debugMode == "");
               if(_loc1_)
               {
               }
            }
            addr86:
            §§push(SystemManager.rawStage.loaderInfo.parameters.debugMode == "true");
         }
         return §§pop();
      }
      
      public function get debugLayerUrl() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(SystemManager.rawStage.loaderInfo.parameters.debugLayerUrl == null);
            if(!(_loc1_ && _loc2_))
            {
               if(!§§pop())
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     §§pop();
                     if(!_loc1_)
                     {
                        §§push(SystemManager.rawStage.loaderInfo.parameters.debugLayerUrl == "");
                     }
                  }
               }
            }
            if(§§pop())
            {
               if(_loc1_)
               {
               }
            }
            return SystemManager.rawStage.loaderInfo.parameters.debugLayerUrl;
         }
         return "xml/cvFileLinks.xml";
      }
      
      public function get cvXmlRuntimePath() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(SystemManager.rawStage.loaderInfo.parameters.cvtagruntimepath == null);
            if(!(_loc2_ && _loc2_))
            {
               if(!§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§pop();
                     §§goto(addr75);
                  }
               }
            }
            if(§§pop())
            {
               if(_loc1_)
               {
                  addr75:
                  if(_loc1_ || _loc1_)
                  {
                     §§push(SystemManager.rawStage.loaderInfo.parameters.cvtagruntimepath == "");
                  }
                  return "xml/cvRuntimeLinks.xml";
               }
            }
         }
         return SystemManager.rawStage.loaderInfo.parameters.cvtagruntimepath;
      }
      
      public function get isIE() : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            if(SystemManager.rawStage.loaderInfo.parameters.isIE == null)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            var _loc1_:* = SystemManager.rawStage.loaderInfo.parameters.isIE;
            if(!_loc3_)
            {
               §§push("true");
               if(!_loc3_)
               {
                  if(§§pop() === _loc1_)
                  {
                     if(_loc2_)
                     {
                        §§push(0);
                        if(_loc3_ && _loc2_)
                        {
                           addr107:
                        }
                     }
                     §§goto(addr112);
                  }
                  else
                  {
                     §§push("false");
                  }
               }
               if(§§pop() !== _loc1_)
               {
                  §§push(2);
               }
               §§goto(addr112);
            }
            §§push(1);
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr107);
            }
            addr112:
            switch(§§pop())
            {
               case 0:
                  §§push(true);
                  if(_loc2_)
                  {
                     return §§pop();
                  }
                  break;
               case 1:
                  return false;
               default:
                  return SystemManager.rawStage.loaderInfo.parameters.isIE as Boolean;
            }
            return §§pop();
         }
         return false;
      }
      
      public function get isSsoUser() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§goto(addr111);
         }
         §§push(false);
         if(_loc1_ || _loc1_)
         {
            §§goto(addr109);
         }
         else
         {
            addr111:
            if(SystemManager.rawStage.loaderInfo.parameters.isSsoUser == null)
            {
               if(!(_loc2_ && _loc2_))
               {
                  §§push(false);
                  if(!_loc2_)
                  {
                     return §§pop();
                  }
               }
               else
               {
                  addr56:
                  §§push(true);
                  if(_loc1_ || Boolean(this))
                  {
                  }
               }
               return §§pop();
            }
            if(SystemManager.rawStage.loaderInfo.parameters.isSsoUser != "true")
            {
               §§push(SystemManager.rawStage.loaderInfo.parameters.isSsoUser == "false");
               if(_loc1_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc1_ || _loc2_)
                     {
                     }
                  }
               }
               addr109:
               return §§pop();
            }
            if(!(_loc2_ && _loc1_))
            {
               §§goto(addr56);
            }
            §§push(false);
            return §§pop();
         }
      }
      
      private function get developerSettingsProxy() : DeveloperSettingsProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._developerSettingsProxy);
            if(_loc2_ || _loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr44:
               §§push(this._developerSettingsProxy);
            }
            return §§pop();
         }
         this._developerSettingsProxy = DeveloperSettingsProxy(facade.retrieveProxy(DeveloperSettingsProxy.NAME));
         §§goto(addr44);
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._configProxy);
            if(!(_loc2_ && _loc1_))
            {
               if(§§pop() == null)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr48:
               §§push(this._configProxy);
            }
            return §§pop();
         }
         this._configProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         §§goto(addr48);
      }
      
      public function get evoucherUrl() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.evoucherUrl == null)
            {
               if(_loc1_)
               {
                  §§push(this.developerSettingsProxy);
                  if(_loc1_)
                  {
                     §§push(§§pop() == null);
                     if(_loc1_ || Boolean(this))
                     {
                        §§push(!§§pop());
                        if(!_loc2_)
                        {
                           if(§§pop())
                           {
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        §§goto(addr76);
                     }
                     §§pop();
                     if(_loc1_ || _loc2_)
                     {
                     }
                  }
                  addr73:
                  addr76:
                  if(!§§pop())
                  {
                     §§push("/service/evoucher/redeemCode.php");
                  }
                  return §§pop();
                  §§push(§§pop().devPort == 8082);
               }
               §§push("http://fhattop-cityrama2-editor.bpdevsys-cityrama.bigpoint.net/service/evoucher/redeemCode.php");
               if(!_loc2_)
               {
                  return §§pop();
               }
               §§goto(addr76);
            }
            else
            {
               return SystemManager.rawStage.loaderInfo.parameters.evoucherUrl;
            }
         }
         §§goto(addr73);
         §§push(this.developerSettingsProxy);
      }
      
      public function get unreadMessages() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.unreadMessages == null)
            {
               if(_loc2_ && _loc1_)
               {
                  addr90:
                  §§push(false);
               }
            }
            else if(SystemManager.rawStage.loaderInfo.parameters.unreadMessages == "true")
            {
               if(!_loc2_)
               {
                  §§push(true);
                  if(!_loc2_)
                  {
                     return §§pop();
                  }
               }
               else
               {
                  §§goto(addr90);
               }
            }
            else
            {
               §§push(SystemManager.rawStage.loaderInfo.parameters.unreadMessages == "false");
               if(_loc1_ || _loc2_)
               {
                  if(§§pop())
                  {
                     if(!(_loc2_ && _loc1_))
                     {
                        §§push(false);
                        if(_loc1_)
                        {
                           return §§pop();
                        }
                     }
                  }
                  §§goto(addr90);
               }
            }
            §§goto(addr91);
         }
         §§push(false);
         if(!_loc2_)
         {
            return §§pop();
         }
         addr91:
         return §§pop();
      }
      
      public function get offerSold() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.soldOffers == null)
            {
               if(!_loc1_)
               {
                  §§push(false);
                  if(_loc2_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr100);
            }
            else
            {
               if(SystemManager.rawStage.loaderInfo.parameters.soldOffers == "true")
               {
                  if(_loc2_)
                  {
                     §§push(true);
                     if(!(_loc1_ && Boolean(this)))
                     {
                        return §§pop();
                     }
                     addr84:
                     if(§§pop())
                     {
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                  }
                  §§push(false);
                  if(!(_loc1_ && _loc1_))
                  {
                     addr100:
                     return §§pop();
                  }
               }
               §§goto(addr102);
            }
            §§goto(addr102);
         }
         addr102:
         false;
         return §§pop();
      }
      
      public function get buffLevel() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            if(SystemManager.rawStage.loaderInfo.parameters.buffLevel != null)
            {
               if(!_loc2_)
               {
                  return int(SystemManager.rawStage.loaderInfo.parameters.buffLevel);
               }
            }
         }
         return 6;
      }
      
      public function get marketLevel() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.marketLevel != null)
            {
               if(!_loc2_)
               {
                  return int(SystemManager.rawStage.loaderInfo.parameters.marketLevel);
               }
            }
         }
         return 5;
      }
      
      public function get newsscreenLinkType() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.newsscreenLinkType != null)
            {
               if(_loc1_ || _loc1_)
               {
               }
            }
            return "";
         }
         return SystemManager.rawStage.loaderInfo.parameters.newsscreenLinkType;
      }
      
      public function get newsscreenLinkValue() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.newsscreenLinkValue != null)
            {
               if(_loc1_)
               {
                  return SystemManager.rawStage.loaderInfo.parameters.newsscreenLinkValue;
               }
            }
         }
         return "";
      }
      
      public function get improvementLevel() : int
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            if(SystemManager.rawStage.loaderInfo.parameters.improvmentLevel != null)
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            return 7;
         }
         return int(SystemManager.rawStage.loaderInfo.parameters.improvementLevel);
      }
      
      public function get boosterPackLevel() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.boosterStoreLevel != null)
            {
               if(_loc1_)
               {
                  return int(SystemManager.rawStage.loaderInfo.parameters.boosterStoreLevel);
               }
            }
         }
         return 7;
      }
      
      public function get cinemaInMaintenance() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.cinemaMaintenance == null)
            {
               if(!_loc1_)
               {
                  §§push(false);
                  if(_loc2_ || _loc1_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr47);
            }
         }
         addr47:
         true;
         return §§pop();
      }
      
      public function get cinemaDisabled() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.cinemaDisabled == null)
            {
               if(_loc1_ || _loc2_)
               {
               }
               §§goto(addr41);
            }
            addr41:
            return §§pop();
            §§push(true);
         }
         §§push(false);
         if(!_loc2_)
         {
            return §§pop();
         }
         §§goto(addr41);
      }
      
      public function get upsellingEnabled() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            if(SystemManager.rawStage.loaderInfo.parameters.upsell == null)
            {
               if(_loc2_)
               {
               }
               §§goto(addr99);
            }
            else if(SystemManager.rawStage.loaderInfo.parameters.upsell == "true")
            {
               if(!(_loc2_ && _loc1_))
               {
                  §§push(true);
                  if(_loc1_ || _loc2_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr101);
            }
            §§push(SystemManager.rawStage.loaderInfo.parameters.upsell == "false");
            if(_loc1_)
            {
               addr93:
               if(§§pop())
               {
                  if(_loc1_)
                  {
                     §§push(false);
                     if(_loc1_)
                     {
                     }
                  }
                  §§goto(addr101);
               }
               addr101:
               return §§pop();
               §§push(false);
            }
            addr99:
            return §§pop();
         }
         §§push(false);
         if(_loc1_)
         {
            return §§pop();
         }
         §§goto(addr93);
      }
      
      public function get friendInviteDisabled() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.inviteDisabled == null)
            {
               if(!(_loc2_ || _loc2_))
               {
                  addr106:
                  §§push(false);
               }
            }
            else if(SystemManager.rawStage.loaderInfo.parameters.inviteDisabled == "true")
            {
               if(_loc2_)
               {
                  §§push(true);
                  if(!(_loc1_ && _loc1_))
                  {
                     return §§pop();
                  }
                  addr94:
                  if(§§pop())
                  {
                     if(_loc2_ || _loc2_)
                     {
                        §§push(false);
                        if(_loc2_)
                        {
                           §§goto(addr105);
                        }
                     }
                  }
               }
               §§goto(addr106);
            }
            else
            {
               §§push(SystemManager.rawStage.loaderInfo.parameters.inviteDisabled == "false");
               if(_loc2_ || _loc1_)
               {
                  §§goto(addr94);
               }
            }
            return §§pop();
         }
         §§push(false);
         if(_loc2_ || Boolean(this))
         {
            return §§pop();
         }
         addr105:
         return §§pop();
      }
      
      public function get pid() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(SystemManager.rawStage.loaderInfo.parameters.projectId == null)
            {
               if(!_loc2_)
               {
                  return 865;
               }
            }
         }
         return SystemManager.rawStage.loaderInfo.parameters.projectId;
      }
      
      public function get eventStreamContext() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            if(SystemManager.rawStage.loaderInfo.parameters.eventStream == null)
            {
               if(_loc2_ || _loc1_)
               {
               }
            }
            return SystemManager.rawStage.loaderInfo.parameters.eventStream;
         }
         return "";
      }
   }
}

