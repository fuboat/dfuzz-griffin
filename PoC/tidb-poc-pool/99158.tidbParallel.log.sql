select  
  subq_2.c0 as c0, 
  ref_7.student_id2 as c1, 
  subq_1.c0 as c2, 
  subq_0.c0 as c3
from 
  (select  
            ref_2.ttt as c0
          from 
            students3 as ref_0
                inner join students as ref_1
                on (ref_0.student_id4 = ref_1.student_id )
              inner join students3 as ref_2
              on (((ref_1.student_id <>
-- 932021116
 ref_0.xxxxxxxx) 
                    and (((select ttt from students3)
                           ||
-- 902504178
 ref_0.ttt) 
                      and (ref_0.xxxxxxxx AND
-- 660056565
 null))) 
                  and (EXISTS (
                    select  
                        (select xxxxxxxx from students3)
                           as c0, 
                        ref_3.student_id4 as c1, 
                        ref_1.student_id3 as c2, 
                        ref_0.ttt as c3, 
                        ref_0.ttt as c4, 
                        ref_3.student_id4 as c5, 
                        ref_3.student_id4 as c6, 
                        ref_0.student_id4 as c7, 
                        ref_0.student_id4 as c8, 
                        ref_2.student_id4 as c9
                      from 
                        students3 as ref_3
                      where (select student_id4 from students3)
                           is NULL)))
          where ref_2.ttt <
-- 1898823138
 ref_0.ttt) as subq_0
      inner join (select  
            70 as c0
          from 
            students3 as ref_4
              left join students as ref_5
              on (EXISTS (
                  select  
                      ref_4.ttt as c0, 
                      ref_5.student_id3 as c1, 
                      ref_6.ttt as c2
                    from 
                      students3 as ref_6
                    where (select xxxxxxxx from students3)
                         &
-- 2053532090
 ref_6.ttt))
          where ref_5.student_id is not NULL) as subq_1
      on ((null <=
-- 908604521
 subq_1.c0) 
          or (subq_1.c0 is NULL))
    right join students as ref_7
      inner join (select  
            ref_8.student_id3 as c0, 
            ref_8.student_id2 as c1, 
            ref_8.student_id2 as c2
          from 
            students as ref_8
          where ref_8.student_id2 is NULL) as subq_2
      on (subq_2.c0 is NULL)
    on ((1<>1))
where subq_0.c0 &
-- 1400264201
 nullif(case when (1=1) then nullif((select xxxxxxxx from students3)
          ,
        null) else nullif((select xxxxxxxx from students3)
          ,
        null) end
      ,
    coalesce(VALUES
-- 1058034297
(
        subq_1.c0),
      INET_NTOA
-- 1744959366
(
        null)))