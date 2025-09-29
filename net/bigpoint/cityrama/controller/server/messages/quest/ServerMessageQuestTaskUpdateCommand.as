package net.bigpoint.cityrama.controller.server.messages.quest
{
   import net.bigpoint.cityrama.model.quest.QuestProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.model.server.vo.server.QuestCompleteCostVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerMessageQuestTaskUpdateCommand extends SimpleCommand
   {
      public function ServerMessageQuestTaskUpdateCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:MessageVo = MessageVo(param1.getBody());
         var _loc3_:QuestProxy = QuestProxy(facade.retrieveProxy(QuestProxy.NAME));
         var _loc4_:QuestCompleteCostVo = null;
         if(_loc5_ || Boolean(this))
         {
            §§push(_loc2_.json.q == null);
            if(_loc5_)
            {
               addr80:
               §§push(!§§pop());
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  if(§§pop())
                  {
                     if(_loc6_)
                     {
                     }
                     addr79:
                     §§push(!§§pop());
                  }
               }
               if(§§pop())
               {
                  if(_loc5_)
                  {
                     _loc4_ = new QuestCompleteCostVo(_loc2_.json.q.u);
                  }
                  §§goto(addr121);
               }
               _loc3_.updateTask(_loc2_.json.q.t,_loc2_.json.q.cid,_loc2_.json.q.s,_loc2_.json.q.v,_loc2_.json.q.qid,_loc4_);
               §§goto(addr121);
            }
            §§pop();
            if(_loc6_ && Boolean(_loc3_))
            {
            }
            addr121:
            return;
         }
         §§push(_loc2_.json.q.u == null);
         if(_loc5_)
         {
            §§goto(addr79);
         }
         §§goto(addr80);
      }
   }
}

