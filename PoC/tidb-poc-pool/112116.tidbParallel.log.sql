select  
  (select student_id4 from students3)
     as c0, 
  62 as c1, 
  subq_0.c18 as c2, 
  (select student_id2 from students)
     as c3, 
  subq_1.c5 as c4, 
  subq_1.c5 as c5, 
  coalesce(subq_1.c3,
    subq_1.c3) as c6, 
  subq_0.c12 as c7, 
  (select student_id4 from students3)
     as c8, 
  subq_0.c17 as c9, 
  RIGHT
-- 2088329528
(
    subq_1.c3,
    subq_0.c9) as c10, 
  subq_1.c0 as c11
from 
  (select  
          ref_1.student_id as c0, 
          (select student_id2 from students)
             as c1, 
          ref_1.student_id as c2, 
          (select ttt from students3)
             as c3, 
          ref_1.student_id as c4, 
          ref_3.student_id2 as c5, 
          ref_3.student_id as c6, 
          ref_3.student_id2 as c7, 
          ref_0.student_id4 as c8, 
          ref_3.student_id as c9, 
          ref_0.ttt as c10, 
          case when ref_1.student_id <=
-- 1308330959
 ref_2.ttt then ref_0.ttt else ref_0.ttt end
             as c11, 
          ref_0.student_id4 as c12, 
          ref_1.student_id2 as c13, 
          ref_1.student_id2 as c14, 
          ref_3.student_id3 as c15, 
          ref_3.student_id3 as c16, 
          ref_3.student_id as c17, 
          ref_0.ttt as c18, 
          ref_2.ttt as c19, 
          (select student_id3 from students)
             as c20, 
          ref_3.student_id as c21, 
          ref_2.ttt as c22, 
          ref_1.student_id3 as c23
        from 
          students3 as ref_0
              inner join students as ref_1
              on (ref_0.xxxxxxxx <=
-- 1284614710
 ref_0.ttt)
            right join students3 as ref_2
              inner join students as ref_3
              on (ref_2.xxxxxxxx OR
-- 380591486
 ref_2.ttt)
            on (ref_1.student_id3 = ref_2.student_id4 )
        where ref_1.student_id2 =
-- 1927473819
 ref_0.ttt) as subq_0
    right join (select  
          ref_7.ttt as c0, 
          ref_5.student_id2 as c1, 
          ref_6.ttt as c2, 
          ref_7.xxxxxxxx as c3, 
          ref_6.student_id4 as c4, 
          45 as c5
        from 
          students as ref_4
            inner join students as ref_5
                  left join students3 as ref_6
                  on (ref_6.ttt !=
-- 1443862327
 ref_5.student_id3)
                right join students3 as ref_7
                on ((ref_6.xxxxxxxx |
-- 1670325922
 ref_6.ttt) 
                    or (ref_7.ttt |
-- 1043376243
 ref_7.ttt))
              inner join students3 as ref_8
              on (((1=1)) 
                  and (EXISTS (
                    select  
                        ref_6.xxxxxxxx as c0, 
                        ref_7.student_id4 as c1, 
                        ref_7.xxxxxxxx as c2, 
                        ref_8.xxxxxxxx as c3, 
                        ref_8.ttt as c4, 
                        ref_7.student_id4 as c5, 
                        ref_5.student_id as c6
                      from 
                        students3 as ref_9
                      where (1<>1))))
            on (ref_8.xxxxxxxx >
-- 1832237385
 ref_5.student_id)
        where ((ref_7.xxxxxxxx is not NULL) 
            or ((1=1))) 
          or ((ref_7.xxxxxxxx %
-- 1170388403
 ref_8.ttt) 
            or (ref_4.student_id &
-- 263810615
 ref_5.student_id))) as subq_1
    on (subq_0.c1 = subq_1.c1 )
where subq_0.c22 %
-- 1098526873
 VALUES
-- 1569856258
(
    subq_0.c4)