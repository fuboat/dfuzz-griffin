select  
  case when (subq_1.c7 %
-- 1170388403
 subq_1.c9) 
      or (subq_1.c3 /
-- 1445913373
 subq_1.c1) then case when case when subq_1.c6 OR
-- 433142383
 subq_1.c7 then (select student_id from students)
             else (select student_id from students)
             end
           ||
-- 766004082
 subq_1.c6 then subq_1.c5 else subq_1.c5 end
       else case when case when subq_1.c6 OR
-- 433142383
 subq_1.c7 then (select student_id from students)
             else (select student_id from students)
             end
           ||
-- 766004082
 subq_1.c6 then subq_1.c5 else subq_1.c5 end
       end
     as c0, 
  subq_1.c11 as c1, 
  subq_1.c11 as c2
from 
  (select  
        ref_4.student_id4 as c0, 
        ref_3.ttt as c1, 
        case when ref_4.ttt &
-- 417023023
 ref_0.student_id then ref_1.student_id4 else ref_1.student_id4 end
           as c2, 
        ref_0.student_id3 as c3, 
        60 as c4, 
        94 as c5, 
        VALUES
-- 96759867
(
          ref_4.xxxxxxxx) as c6, 
        case when (26 ||
-- 1576223060
 ref_4.ttt) 
            and (ref_1.xxxxxxxx <
-- 157840563
 ref_3.ttt) then ref_4.ttt else ref_4.ttt end
           as c7, 
        ref_3.student_id4 as c8, 
        ref_0.student_id2 as c9, 
        subq_0.c0 as c10, 
        ref_0.student_id2 as c11
      from 
        students as ref_0
              left join students3 as ref_1
                right join students as ref_2
                on (ref_1.xxxxxxxx ||
-- 973161140
 ref_1.xxxxxxxx)
              on (ref_0.student_id = ref_1.student_id4 )
            inner join students3 as ref_3
              inner join students3 as ref_4
              on (ref_3.xxxxxxxx is NULL)
            on (ref_0.student_id2 = ref_3.student_id4 )
          right join (select  
                (select student_id4 from students3)
                   as c0, 
                ref_5.student_id4 as c1
              from 
                students3 as ref_5
              where EXISTS (
                select  
                    ref_5.ttt as c0, 
                    ref_6.student_id3 as c1, 
                    ref_5.ttt as c2, 
                    ref_6.student_id3 as c3, 
                    ref_6.student_id as c4, 
                    ref_5.student_id4 as c5, 
                    ref_5.student_id4 as c6, 
                    ref_6.student_id2 as c7, 
                    ref_6.student_id as c8, 
                    ref_6.student_id as c9, 
                    ref_5.ttt as c10
                  from 
                    students as ref_6
                  where (EXISTS (
                      select  
                          ref_7.xxxxxxxx as c0, 
                          70 as c1, 
                          ref_7.xxxxxxxx as c2, 
                          ref_6.student_id2 as c3, 
                          ref_5.student_id4 as c4, 
                          ref_6.student_id3 as c5
                        from 
                          students3 as ref_7
                        where ref_6.student_id2 LIKE
-- 2126925575
 ref_7.ttt)) 
                    or (ref_5.ttt OR
-- 1305369615
 ref_5.ttt))) as subq_0
          on (ref_0.student_id2 = subq_0.c0 )
      where (1=1)) as subq_1
where ((subq_1.c4 !=
-- 1098526873
 subq_1.c8) 
    or (case when EXISTS (
          select  
              ref_9.student_id as c0, 
              (select student_id3 from students)
                 as c1, 
              ref_9.student_id2 as c2
            from 
              students3 as ref_8
                inner join students as ref_9
                on ((1=1))
            where (1<>1)) then subq_1.c7 else subq_1.c7 end
         XOR
-- 766531234
 subq_1.c6)) 
  and (subq_1.c7 |
-- 1799906078
 case when subq_1.c6 LIKE
-- 842898927
 subq_1.c8 then subq_1.c7 else subq_1.c7 end
      )