package net.bigpoint.cityrama.view.cursor
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerImprovementConstants;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.improvement.ImprovementCursorProxy;
   import net.bigpoint.cityrama.model.improvement.ImprovementLayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigImprovementDTO;
   import net.bigpoint.cityrama.view.application.ApplicationMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class AttachImprovementToCursorCommand extends SimpleCommand
   {
      public function AttachImprovementToCursorCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
         }
      }
      
      public static function getColorByQuality(param1:String) : uint
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1;
         if(!(_loc4_ && _loc3_))
         {
            §§push(ServerImprovementConstants.QUALITY_COMMON);
            if(_loc3_ || _loc3_)
            {
               §§push(_loc2_);
               if(_loc3_ || Boolean(_loc2_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§push(0);
                        if(_loc4_ && AttachImprovementToCursorCommand)
                        {
                        }
                     }
                     addr191:
                  }
                  else
                  {
                     §§push(ServerImprovementConstants.QUALITY_EPIC);
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        §§push(_loc2_);
                        if(!_loc4_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc4_)
                              {
                                 addr168:
                                 §§push(2);
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                           else
                           {
                              §§push(ServerImprovementConstants.QUALITY_RARE);
                              if(_loc4_ && Boolean(param1))
                              {
                              }
                              addr181:
                              §§push(_loc2_);
                           }
                        }
                     }
                  }
                  §§goto(addr196);
               }
               addr182:
               if(§§pop() === §§pop())
               {
                  addr183:
                  §§push(3);
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§goto(addr191);
                  }
               }
               else
               {
                  §§push(4);
               }
               §§goto(addr196);
            }
            §§push(_loc2_);
            if(!(_loc4_ && Boolean(param1)))
            {
               if(§§pop() === §§pop())
               {
                  if(!(_loc4_ && AttachImprovementToCursorCommand))
                  {
                     §§goto(addr168);
                  }
                  §§goto(addr196);
               }
               else
               {
                  §§goto(addr181);
                  §§push(ServerImprovementConstants.QUALITY_LEGENDARY);
               }
               §§goto(addr183);
            }
            §§goto(addr182);
         }
         §§push(1);
         if(_loc4_)
         {
            §§goto(addr191);
         }
         addr196:
         loop0:
         while(true)
         {
            switch(§§pop())
            {
               case 0:
                  §§push(11861760);
                  if(_loc3_)
                  {
                     return §§pop();
                  }
                  continue;
               case 1:
                  §§push(11491298);
                  if(_loc3_ || AttachImprovementToCursorCommand)
                  {
                     return §§pop();
                  }
                  break loop0;
               case 2:
                  §§push(2208717);
                  if(_loc3_ || Boolean(param1))
                  {
                     break loop0;
                  }
                  break;
               case 3:
                  §§push(16751616);
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     break;
                  }
                  continue;
               default:
                  throw RamaCityError("Somethings wrong quality not found");
            }
            return §§pop();
         }
         return §§pop();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc2_:Number = param1.getBody() as Number;
         var _loc3_:GameConfigProxy = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         var _loc4_:ConfigImprovementDTO = _loc3_.config.improvements[_loc2_];
         var _loc5_:ApplicationMediator = facade.retrieveMediator(ApplicationMediator.NAME) as ApplicationMediator;
         if(_loc8_)
         {
            facade.registerMediator(new MouseAttachLayerMediator(MouseAttachLayerMediator.NAME,_loc5_.component.mainView.mouseAttachLayer));
            if(_loc7_ && Boolean(param1))
            {
            }
            §§goto(addr105);
         }
         if(getColorByQuality(_loc4_.quality) != -1)
         {
            if(!(_loc7_ && Boolean(_loc2_)))
            {
               sendNotification(ApplicationNotificationConstants.ATTACH_GFX_TO_CURSOR,{
                  "dynaVo":ImprovementLayerProxy.improvementGfx(_loc4_,ImprovementLayerProxy.SIZE_MINI),
                  "trailColor":getColorByQuality(_loc4_.quality)
               });
            }
         }
         addr105:
         var _loc6_:ImprovementCursorProxy = facade.retrieveProxy(ImprovementCursorProxy.NAME) as ImprovementCursorProxy;
         _loc6_.currentSelectedImprovementCid = _loc4_.id;
      }
   }
}

