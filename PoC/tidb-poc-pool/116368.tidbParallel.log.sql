select  
  ref_10.student_id4 as c0, 
  case when case when subq_0.c5 %
-- 1639672320
 ref_10.xxxxxxxx then null else null end
         /
-- 1333726965
 (select xxxxxxxx from students3)
         then case when subq_0.c0 %
-- 1703387973
 18 then ref_10.student_id4 else ref_10.student_id4 end
       else case when subq_0.c0 %
-- 1703387973
 18 then ref_10.student_id4 else ref_10.student_id4 end
       end
     as c1, 
  40 as c2, 
  ref_10.student_id4 as c3, 
  ref_10.ttt as c4, 
  subq_1.c1 as c5, 
  case when subq_0.c5 is NULL then subq_1.c1 else subq_1.c1 end
     as c6
from 
  (select  
          ref_7.xxxxxxxx as c0, 
          ref_3.student_id as c1, 
          ref_8.student_id3 as c2, 
          ref_8.student_id as c3, 
          ref_4.xxxxxxxx as c4, 
          ref_2.ttt as c5, 
          ref_4.ttt as c6, 
          ref_0.student_id4 as c7
        from 
          students3 as ref_0
                inner join students as ref_1
                on ((1=1))
              inner join students3 as ref_2
                inner join students as ref_3
                  right join students3 as ref_4
                  on (ref_4.xxxxxxxx LIKE
-- 990687681
 ref_4.xxxxxxxx)
                on (ref_2.ttt = ref_4.ttt )
              on (ref_1.student_id3 is NULL)
            left join students3 as ref_5
              left join students as ref_6
                  left join students3 as ref_7
                  on (ref_7.ttt <=
-- 225040072
 ref_6.student_id3)
                inner join students as ref_8
                on ((select xxxxxxxx from students3)
                       XOR
-- 657994585
 84)
              on (ref_5.ttt <
-- 614650272
 ref_6.student_id)
            on (ref_2.student_id4 = ref_7.student_id4 )
        where (ref_2.student_id4 %
-- 84938416
 ref_7.student_id4) 
          or (ref_7.xxxxxxxx is NULL)) as subq_0
    inner join (select  
            ref_9.student_id2 as c0, 
            ref_9.student_id as c1, 
            18 as c2
          from 
            students as ref_9
          where (1<>1)) as subq_1
      left join students3 as ref_10
      on (ref_10.student_id4 <=
-- 1909757532
 subq_1.c0)
    on (ref_10.ttt !=
-- 388568830
 VALUES
-- 1232549909
(
          ref_10.xxxxxxxx))
where subq_0.c7 /
-- 1445913373
 subq_0.c6