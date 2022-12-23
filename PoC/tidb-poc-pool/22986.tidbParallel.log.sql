WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0
  from 
    students as ref_0
  where ref_0.student_id2 is NULL), 

jennifer_1 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    ref_3.student_id2 as c2, 
    (select student_id3 from students)
       as c3, 
    ref_3.student_id as c4, 
    subq_0.c0 as c5, 
    subq_0.c1 as c6, 
    ref_3.student_id as c7
  from 
    (select distinct 
            ref_2.student_id as c0, 
            ref_2.student_id as c1
          from 
            students as ref_1
              inner join students as ref_2
              on ((((select ttt from students3)
                         |
-- 726857769
 (select ttt from students3)
                        ) 
                    or ((ref_1.student_id2 is not NULL) 
                      or ((select ttt from students3)
                           <
-- 941353885
 null))) 
                  or (ref_2.student_id2 is not NULL))
          where null =
-- 1855536242
 ref_1.student_id2) as subq_0
      inner join students as ref_3
      on (subq_0.c1 = ref_3.student_id )
  where null AND
-- 232103654
 case when ref_3.student_id2 is not NULL then case when (1=1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when (1=1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
      )
select  
    subq_1.c5 as c0, 
    subq_1.c8 as c1
  from 
    (select  
          ref_4.c6 as c0, 
          ref_4.c2 as c1, 
          ref_4.c3 as c2, 
          91 as c3, 
          ref_6.student_id4 as c4, 
          ref_4.c0 as c5, 
          ref_5.student_id3 as c6, 
          ref_5.student_id as c7, 
          ref_5.student_id3 as c8, 
          ref_6.student_id4 as c9
        from 
          jennifer_1 as ref_4
            right join students as ref_5
              left join students3 as ref_6
              on (ref_6.student_id4 is not NULL)
            on (ref_5.student_id2 is NULL)
        where (ref_6.xxxxxxxx LIKE
-- 1208734689
 ref_6.ttt) 
          and (ref_6.ttt <=
-- 431212037
 ref_5.student_id)) as subq_1
  where (case when (EXISTS (
            select  
                subq_1.c4 as c0, 
                22 as c1, 
                subq_1.c3 as c2, 
                subq_1.c5 as c3, 
                subq_1.c5 as c4, 
                subq_1.c0 as c5, 
                75 as c6
              from 
                students3 as ref_7
              where ref_7.xxxxxxxx /
-- 52165898
 (select student_id4 from students3)
                  )) 
          and (((select ttt from students3)
                 OR
-- 380591486
 (select ttt from students3)
                ) 
            or ((null &&
-- 2112528260
 (select xxxxxxxx from students3)
                  ) 
              and (((select student_id3 from students)
                     is NULL) 
                and (EXISTS (
                  select  
                      ref_8.xxxxxxxx as c0
                    from 
                      students3 as ref_8
                    where subq_1.c1 is NULL))))) then case when (((select ttt from students3)
                   >=
-- 1571851391
 40) 
              or ((select ttt from students3)
                   |
-- 726857769
 null)) 
            and ((select ttt from students3)
                 XOR
-- 1431399260
 (select ttt from students3)
                ) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when (((select ttt from students3)
                   >=
-- 1571851391
 40) 
              or ((select ttt from students3)
                   |
-- 726857769
 null)) 
            and ((select ttt from students3)
                 XOR
-- 1431399260
 (select ttt from students3)
                ) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
         >
-- 605419535
 (select xxxxxxxx from students3)
        ) 
    and (case when (subq_1.c1 *
-- 2091115381
 (select xxxxxxxx from students3)
              ) 
          and (subq_1.c8 <
-- 73333996
 (select xxxxxxxx from students3)
              ) then case when subq_1.c8 is NULL then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when subq_1.c8 is NULL then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         >=
-- 418775270
 case when (subq_1.c8 %
-- 1639672320
 subq_1.c8) 
          or ((select xxxxxxxx from students3)
               ||
-- 1614579988
 (select xxxxxxxx from students3)
              ) then VALUES
-- 944090200
(
          subq_1.c8) else VALUES
-- 944090200
(
          subq_1.c8) end
        )
