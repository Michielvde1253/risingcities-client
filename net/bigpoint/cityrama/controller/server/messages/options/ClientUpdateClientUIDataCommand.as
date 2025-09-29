package net.bigpoint.cityrama.controller.server.messages.options
{
   import net.bigpoint.cityrama.constants.ServerMessageConstants;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.model.server.ServerCommunicationProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ClientUpdateClientUIDataCommand extends SimpleCommand implements ICommand
   {
      public function ClientUpdateClientUIDataCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ServerCommunicationProxy = facade.retrieveProxy(ServerCommunicationProxy.NAME) as ServerCommunicationProxy;
         var _loc3_:Object = new Object();
         if(!(_loc5_ && Boolean(this)))
         {
            _loc3_.dat = new Object();
            if(!(_loc5_ && Boolean(param1)))
            {
               _loc3_.dat.lowTrf = !OptionsGlobalVariables.getInstance().normalCitizenAmount;
               if(_loc6_ || Boolean(this))
               {
               }
               addr142:
               _loc3_.dat.vpi = OptionsGlobalVariables.getInstance().viewedPlayfieldItemConfigIds;
               if(_loc6_)
               {
                  addr157:
                  _loc3_.dat.vq = OptionsGlobalVariables.getInstance().viewedQuests;
               }
            }
            §§goto(addr163);
         }
         _loc3_.dat.lowGq = !OptionsGlobalVariables.getInstance().highQuality;
         if(!_loc5_)
         {
            _loc3_.dat.hTips = OptionsGlobalVariables.getInstance().showFloater;
            if(_loc6_ || Boolean(param1))
            {
               _loc3_.dat.hFloater = OptionsGlobalVariables.getInstance().showDropIcons;
               if(_loc6_ || Boolean(_loc3_))
               {
                  _loc3_.dat.rc = OptionsGlobalVariables.getInstance().showRCVerification;
                  if(_loc6_)
                  {
                     _loc3_.dat.fastIlayer = OptionsGlobalVariables.getInstance().fasterNotification;
                     if(_loc5_ && Boolean(this))
                     {
                     }
                  }
                  addr134:
                  _loc3_.dat.soundOn = OptionsGlobalVariables.getInstance().soundActive;
                  if(!_loc5_)
                  {
                     §§goto(addr142);
                  }
               }
               _loc3_.dat.fsOn = OptionsGlobalVariables.getInstance().fullscreenActive;
               if(!(_loc5_ && Boolean(param1)))
               {
                  §§goto(addr134);
               }
            }
            §§goto(addr157);
         }
         addr163:
         var _loc4_:MessageVo = _loc2_.createMessage(_loc3_,ServerMessageConstants.UPDATE_CLIENT_UI_DATA);
         if(_loc6_ || Boolean(param1))
         {
            _loc2_.sendMessage(_loc4_);
         }
      }
   }
}

