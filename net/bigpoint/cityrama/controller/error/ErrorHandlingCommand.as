package net.bigpoint.cityrama.controller.error
{
   import com.greensock.TweenMax;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.MiniLayerConstants;
   import net.bigpoint.cityrama.init.SystemManager;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.BuildingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ErrorHandlingCommand extends SimpleCommand
   {
      private static const ERROR_LEVEL_FATAL:int = 1;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         ERROR_LEVEL_FATAL = 1;
      }
      
      private const ERROR_LEVEL_FATAL_USER_DATA_CORRUPT:int = 2;
      
      private var _errorMessage:String;
      
      public function ErrorHandlingCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(!(_loc4_ && Boolean(param1)))
         {
            §§goto(addr62);
         }
         §§push(0);
         if(_loc4_)
         {
         }
         addr62:
         if(ApplicationNotificationConstants.ERROR_BUILDING_DTO_CORRUPT !== _loc2_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               this.handleCorruptBuildingDTO(BuildingDTO(param1.getBody()));
               if(_loc3_)
               {
                  break;
               }
         }
      }
      
      private function handleCorruptBuildingDTO(param1:BuildingDTO) : void
      {
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = true;
         var _loc3_:Object = null;
         var _loc4_:ConfigPhaseDTO = null;
         var _loc5_:ConfigPhaseDTO = null;
         var _loc6_:Boolean = false;
         var _loc7_:* = NaN;
         var _loc2_:PlayerProxy = super.facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy;
         if(_loc13_)
         {
            if(!param1.corruptServerObject.ph)
            {
            }
            §§goto(addr376);
         }
         loop0:
         for each(_loc3_ in param1.corruptServerObject.ph)
         {
            if(_loc13_ || Boolean(param1))
            {
               §§push(0);
               if(_loc13_)
               {
                  var _loc10_:* = §§pop();
                  if(!_loc12_)
                  {
                     §§push(param1.config);
                     if(_loc13_)
                     {
                        var _loc11_:* = §§pop().activePhases;
                        while(true)
                        {
                           §§push(§§hasnext(_loc11_,_loc10_));
                           if(_loc13_ || Boolean(_loc3_))
                           {
                              if(§§pop())
                              {
                                 _loc5_ = §§nextvalue(_loc10_,_loc11_);
                                 if(_loc5_.phaseId == _loc3_.pid)
                                 {
                                    if(_loc13_)
                                    {
                                       _loc6_ = true;
                                    }
                                 }
                                 continue;
                              }
                              if(_loc13_ || Boolean(_loc3_))
                              {
                                 addr208:
                                 if(_loc13_ || Boolean(_loc3_))
                                 {
                                    addr253:
                                    if(_loc13_ || Boolean(param1))
                                    {
                                       §§push(0);
                                       if(_loc13_ || Boolean(this))
                                       {
                                       }
                                       addr254:
                                       §§push(§§pop());
                                       if(!_loc12_)
                                       {
                                          _loc7_ = §§pop();
                                          if(_loc13_ || Boolean(_loc2_))
                                          {
                                             addr265:
                                          }
                                       }
                                       else
                                       {
                                          addr272:
                                          _loc7_ = §§pop();
                                          if(!(_loc13_ || Boolean(_loc3_)))
                                          {
                                             continue loop0;
                                          }
                                       }
                                       §§push(this);
                                       §§push(this.ERROR_LEVEL_FATAL_USER_DATA_CORRUPT);
                                       §§push("Uid:");
                                       if(_loc13_ || Boolean(_loc2_))
                                       {
                                          addr356:
                                          §§push(_loc7_);
                                          if(_loc13_)
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(_loc13_ || Boolean(this))
                                             {
                                                §§push(" ConfigPlayfieldItemId:");
                                                if(_loc13_ || Boolean(_loc2_))
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(!(_loc12_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(param1.config.id);
                                                      if(_loc13_ || Boolean(this))
                                                      {
                                                         §§push(§§pop() + §§pop());
                                                         if(!(_loc12_ && Boolean(this)))
                                                         {
                                                            §§push(" BuildingId: ");
                                                            if(_loc13_ || Boolean(_loc3_))
                                                            {
                                                               §§push(§§pop() + §§pop());
                                                               if(_loc13_)
                                                               {
                                                               }
                                                            }
                                                         }
                                                      }
                                                   }
                                                   addr371:
                                                   §§pop().dispatchError(§§pop(),§§pop() + _loc3_.pid);
                                                   addr368:
                                                   continue loop0;
                                                }
                                                addr365:
                                                §§push(§§pop() + §§pop());
                                                if(!_loc12_)
                                                {
                                                   §§goto(addr368);
                                                }
                                                §§goto(addr371);
                                             }
                                             addr364:
                                             §§goto(addr365);
                                             §§push(" config Phase id: ");
                                          }
                                          §§push(§§pop() + §§pop());
                                          if(_loc13_ || Boolean(_loc3_))
                                          {
                                             §§goto(addr364);
                                          }
                                          §§goto(addr371);
                                       }
                                       §§goto(addr356);
                                       §§push(param1.id);
                                    }
                                    §§goto(addr254);
                                    §§push(-1);
                                 }
                                 §§push(param1.config);
                              }
                              if(!_loc12_)
                              {
                                 if(_loc13_ || Boolean(_loc3_))
                                 {
                                    §§push(0);
                                    if(_loc13_)
                                    {
                                       _loc10_ = §§pop();
                                       if(_loc13_ || Boolean(_loc2_))
                                       {
                                          §§goto(addr208);
                                       }
                                    }
                                    §§goto(addr254);
                                 }
                                 §§goto(addr265);
                              }
                              if(!_loc12_)
                              {
                                 if(_loc6_)
                                 {
                                    continue loop0;
                                 }
                                 if(!(_loc13_ || Boolean(_loc3_)))
                                 {
                                    continue loop0;
                                 }
                              }
                              §§goto(addr265);
                           }
                           break;
                        }
                        loop2:
                        while(§§pop())
                        {
                           _loc5_ = §§nextvalue(_loc10_,_loc11_);
                           if(_loc5_.phaseId == _loc3_.pid)
                           {
                              if(_loc13_)
                              {
                                 _loc6_ = true;
                              }
                           }
                           while(true)
                           {
                              continue loop2;
                           }
                        }
                        addr231:
                        §§goto(addr232);
                        addr230:
                     }
                     addr210:
                     _loc11_ = §§pop().destructionPhases;
                     §§goto(addr229);
                  }
                  addr140:
                  §§push(param1.config);
                  if(_loc13_)
                  {
                     _loc11_ = §§pop().constructionPhases;
                     while(true)
                     {
                        §§push(§§hasnext(_loc11_,_loc10_));
                        if(_loc13_ || Boolean(_loc3_))
                        {
                           if(§§pop())
                           {
                              _loc5_ = §§nextvalue(_loc10_,_loc11_);
                              if(_loc5_.phaseId == _loc3_.pid)
                              {
                                 if(_loc13_)
                                 {
                                    _loc6_ = true;
                                 }
                              }
                              continue;
                           }
                           if(!(_loc12_ && Boolean(_loc2_)))
                           {
                              §§goto(addr186);
                           }
                           §§goto(addr231);
                        }
                        §§goto(addr230);
                     }
                  }
                  §§goto(addr210);
               }
               _loc10_ = §§pop();
               if(_loc13_ || Boolean(this))
               {
                  §§goto(addr140);
               }
               §§goto(addr186);
            }
            if(SystemManager.rawStage.loaderInfo.parameters.uid == null)
            {
               if(_loc12_)
               {
                  continue;
               }
               §§goto(addr253);
            }
            else
            {
               §§push(Number(SystemManager.rawStage.loaderInfo.parameters.uid));
            }
            §§goto(addr272);
         }
         addr376:
      }
      
      private function dispatchError(param1:int, param2:String) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(this))
         {
            this._errorMessage = param2;
         }
         §§push(param1);
         if(!_loc4_)
         {
            var _loc3_:* = §§pop();
            if(_loc5_ || _loc3_)
            {
               addr97:
               §§push(this.ERROR_LEVEL_FATAL_USER_DATA_CORRUPT);
               if(_loc5_ || _loc3_)
               {
                  addr102:
                  if(§§pop() !== _loc3_)
                  {
                     §§push(1);
                  }
               }
               §§goto(addr102);
            }
            §§push(0);
            if(_loc5_ || _loc3_)
            {
               §§goto(addr97);
            }
            §§goto(addr102);
         }
         switch(§§pop())
         {
            case 0:
               TweenMax.delayedCall(2,this.openFatal);
               if(_loc5_ || Boolean(param1))
               {
                  facade.registerCommand(ApplicationNotificationConstants.PHP_SEND_FATAL_ERROR,SendFatalErrorToPHPCommand);
                  if(_loc5_ || Boolean(param2))
                  {
                  }
                  break;
               }
         }
      }
      
      private function openFatal() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.PHP_SEND_FATAL_ERROR,{
               "subject":"Error 37",
               "body":this._errorMessage
            });
            if(!_loc1_)
            {
               sendNotification(MiniLayerConstants.OPEN_MINI_FATAL_ERROR);
            }
         }
      }
   }
}

